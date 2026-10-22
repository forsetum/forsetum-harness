#!/usr/bin/env bash
# Portable package gate. Run with Bash 4+; uses only native shell utilities.
set -Eeuo pipefail
((BASH_VERSINFO[0] >= 4)) || { printf 'FAIL: Bash 4+ required\n' >&2; exit 1; }
ROOT="$(cd -- "${1:-$(dirname -- "${BASH_SOURCE[0]}")/..}" && pwd)"
WORK="$(mktemp -d "${TMPDIR:-/tmp}/forsetum compatibility.XXXXXX")"
trap 'rm -rf -- "$WORK"' EXIT
fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
MODULES=(web-fullstack landing-page sales-outreach general-office mobile-app cli-automation content-marketing research-analysis web-starter it-infra-ops app-maintenance procurement-tender hr-people-ops education-training supply-chain-logistics event-project-mgmt ui-ux-design content-creator digital-advertising academic-education health-medical construction-civil manufacturing-hse culinary-fnb agribusiness-farming sme-business business-growth)
ids() { awk '/^  "modules": \{/ {active=1;next} active && /^    "[^"]+": \{/ {s=$0;sub(/^    "/,"",s);sub(/".*$/,"",s);print s} active && /^  }/ {exit}' "$1" | LC_ALL=C sort; }
block() { awk -v wanted="$2" '/^    "[^"]+": \{/ {s=$0;sub(/^    "/,"",s);sub(/".*$/,"",s);active=(s==wanted)} active {print} active && /^    }/ {exit}' "$1"; }
block_has_top_level_tier() {
  awk '
    function brace_delta(line, i, ch, escaped, in_string, delta) {
      escaped=0; in_string=0; delta=0
      for (i=1; i<=length(line); i++) {
        ch=substr(line,i,1)
        if (in_string) {
          if (escaped) escaped=0
          else if (ch == "\\") escaped=1
          else if (ch == "\"") in_string=0
        } else if (ch == "\"") in_string=1
        else if (ch == "{") delta++
        else if (ch == "}") delta--
      }
      return delta
    }
    NR == 1 { depth=brace_delta($0); next }
    depth == 1 && /^[[:space:]]*"tier"[[:space:]]*:/ { found=1; exit }
    { depth+=brace_delta($0) }
    END { exit(found ? 0 : 1) }
  '
}
fingerprint() { (cd "$1"; find . -type f -print | LC_ALL=C sort | while IFS= read -r file; do cksum "$file"; done; find . -print | LC_ALL=C sort); }
expected="$(printf '%s\n' "${MODULES[@]}" | LC_ALL=C sort)"
printf 'OS: '; uname -a
printf 'Bash: %s\nRoot: %s\n' "$BASH_VERSION" "$ROOT"
INSTALLED="$WORK/installed skill"
bash "$ROOT/scripts/build-skill.sh" --output "$INSTALLED"

RUNTIME="$INSTALLED/runtime"
diff -r "$ROOT/skills/forsetum-harness/runtime" "$RUNTIME" >/dev/null || fail 'tracked runtime drift; regenerate with build-skill.sh'
for name in init bundle validate-harness validate-template; do
  for extension in sh ps1; do
    cmp -s "$ROOT/scripts/$name.$extension" "$RUNTIME/scripts/$name.$extension" || fail "runtime script drift: $name.$extension"
  done
done
VALIDATION_FIXTURE="$WORK/manifest validation fixture"
mkdir -p "$VALIDATION_FIXTURE/scripts"
cp -R "$ROOT/template" "$VALIDATION_FIXTURE/template"
cp "$ROOT/scripts/validate-harness.sh" "$VALIDATION_FIXTURE/scripts/validate-harness.sh"
mutate_security_field() {
  local manifest="$1" mutation="$2"
  awk -v mutation="$mutation" '
    /^    "web-fullstack": \{/ { target=1 }
    target && /^      "security_considerations":[[:space:]]*\[/ {
      if (mutation == "missing") { skip=1; next }
      if (mutation == "empty") print "      \"security_considerations\": [],"
      else print "      \"security_considerations\": \"not-an-array\","
      skip=1; next
    }
    skip { if (/^      \]/) skip=0; next }
    { print }
    target && /^    \},?[[:space:]]*$/ { target=0 }
  ' "$manifest" >"$manifest.tmp" && mv "$manifest.tmp" "$manifest"
}
for mutation in missing empty wrong-type; do
  for lang in en id; do
    manifest="$VALIDATION_FIXTURE/template/$lang/manifest.json"
    cp "$ROOT/template/$lang/manifest.json" "$manifest"
    mutate_security_field "$manifest" "$mutation"
  done
  set +e
  diagnostic="$(bash "$VALIDATION_FIXTURE/scripts/validate-harness.sh" --template en 2>&1)"
  validation_status=$?
  set -e
  [[ "$validation_status" != 0 && "$diagnostic" == *'security_considerations'* ]] || fail "validator accepted or did not identify $mutation security metadata"
done
printf 'PASS: validator rejects missing, empty, and non-array security metadata\n'
cases=0
for lang in en id; do
  bash "$RUNTIME/scripts/validate-harness.sh" --template "$lang"
  bash "$RUNTIME/scripts/validate-template.sh" --template "$lang"
  manifest="$ROOT/template/$lang/manifest.json"
  [[ "$(ids "$manifest")" == "$expected" ]] || fail "$lang inventory must contain the approved 27 modules"
  directories="$(find "$ROOT/template/$lang/modules" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; | LC_ALL=C sort)"
  [[ "$directories" == "$expected" ]] || fail "$lang module directories must match the approved 27 modules"
  diff -r "$ROOT/template/$lang" "$RUNTIME/template/$lang" >/dev/null || fail "$lang runtime template drift"
  for module in "${MODULES[@]}"; do
    metadata="$(block "$manifest" "$module")"
    for field in name category description directory variables readiness_checks persona interview_phases domain_guardrails security_considerations; do
      [[ "$metadata" == *"\"$field\":"* ]] || fail "$lang/$module missing metadata: $field"
    done
    concerns="$(printf '%s\n' "$metadata" | awk '
      /^      "security_considerations":[[:space:]]*\[/ { active=1; next }
      active && /^      \]/ { exit }
      active && /^[[:space:]]*"/ { value=$0; sub(/^[[:space:]]*"/, "", value); sub(/",?[[:space:]]*$/, "", value); print value }
    ')"
    [[ -n "$concerns" ]] || fail "$lang/$module security_considerations must be a non-empty array"
    ! block_has_top_level_tier <<<"$metadata" || fail "$lang/$module contains commercial tier metadata"
    init_target="$WORK/$lang/$module/init target"
    bundle_target="$WORK/$lang/$module/bundle target"
    bash "$RUNTIME/scripts/init.sh" --lang "$lang" --module "$module" --name 'Compatibility Fixture' --target "$init_target" >/dev/null
    bash "$RUNTIME/scripts/bundle.sh" --lang "$lang" --module "$module" --name 'Compatibility Fixture' --dir "$bundle_target" >/dev/null
    for target in "$init_target" "$bundle_target"; do
      [[ -s "$target/AGENTS.md" && -s "$target/docs/INDEX.md" ]] || fail "$lang/$module output missing"
      security_doc="$target/docs/09-governance/security-governance.md"
      [[ -s "$security_doc" ]] || fail "$lang/$module output missing universal security governance"
      if [[ "$lang" == en ]]; then
        grep -Fq 'Security Baseline' "$security_doc" || fail "$lang/$module security baseline missing"
        grep -Fq 'Security assessment completed before planning' "$target/docs/09-governance/implementation-readiness.md" || fail "$lang/$module planning security gate missing"
        grep -Fq 'Controls and verification defined before implementation' "$target/docs/09-governance/implementation-readiness.md" || fail "$lang/$module implementation security gate missing"
      else
        grep -Fq 'Baseline Keamanan' "$security_doc" || fail "$lang/$module security baseline missing"
        grep -Fq 'Penilaian keamanan selesai sebelum perencanaan' "$target/docs/09-governance/implementation-readiness.md" || fail "$lang/$module planning security gate missing"
        grep -Fq 'Kontrol dan verifikasi ditetapkan sebelum implementasi' "$target/docs/09-governance/implementation-readiness.md" || fail "$lang/$module implementation security gate missing"
      fi
      while IFS= read -r concern; do
        grep -Fq -- "$concern" "$security_doc" || fail "$lang/$module security document omitted selected module concern"
        grep -Fq -- "$concern" "$target/docs/09-governance/implementation-readiness.md" || fail "$lang/$module readiness omitted selected module concern"
      done <<<"$concerns"
      ! grep -Fq '{{PROJECT_NAME}}' "$target/AGENTS.md" || fail "$lang/$module name not interpolated"
      while IFS= read -r source; do
        relative="${source#"$ROOT/template/$lang/modules/$module/"}"
        [[ -f "$target/$relative" ]] || fail "$lang/$module overlay missing: $relative"
        if [[ "$relative" == docs/*.md ]]; then
          doc="${relative#docs/}"
          case "$doc" in
            INDEX.md|08-reference/template-variables.md|09-governance/implementation-readiness.md|09-governance/security-governance.md)
              # Legacy module copies are intentionally replaced by core stitching targets.
              grep -Fq -- "$doc" "$target/docs/INDEX.md" || fail "$lang/$module core index omitted protected document: $doc"
              ;;
            *)
              index="$(sed -n '/<!-- MODULE_DOCS_START -->/,/<!-- MODULE_DOCS_END -->/p' "$target/docs/INDEX.md")"
              [[ "$index" == *"($doc)"* ]] || fail "$lang/$module stitched index omitted module document: $doc"
              ;;
          esac
        fi
      done < <(find "$ROOT/template/$lang/modules/$module" -type f -print)
    done
    for target in "$init_target" "$bundle_target"; do
      while IFS= read -r key; do
        grep -Fq -- "{{${key}}}" "$target/docs/08-reference/template-variables.md" || fail "$lang/$module stitched registry omitted $key"
      done < <(printf '%s\n' "$metadata" | sed -n 's/^[[:space:]]*"key": "\([^"]*\)".*/\1/p')
      for field in readiness_checks domain_guardrails; do
        checks="$(printf '%s\n' "$metadata" | awk -v field="$field" '
          $0 ~ "^      \"" field "\": \\[" { active=1; next }
          active && /^      \]/ { exit }
          active { sub(/^[[:space:]]*"/, ""); sub(/",?[[:space:]]*$/, ""); print }
        ')"
        [[ -n "$checks" ]] || fail "$lang/$module manifest $field empty"
        while IFS= read -r check; do
          grep -Fq -- "$check" "$target/docs/09-governance/implementation-readiness.md" || fail "$lang/$module stitched readiness omitted $field: $check"
        done <<<"$checks"
      done
    done
    diff -r "$init_target" "$bundle_target" >/dev/null || fail "$lang/$module init/bundle mismatch"
    cases=$((cases + 1))
    printf 'PASS: %s/%s init and bundle\n' "$lang" "$module"
  done
done
[[ "$cases" == 54 ]] || fail "expected 54 cases, observed $cases"
target="$WORK/conflict target"
mkdir -p "$target/docs"
printf 'keep agents\n' >"$target/AGENTS.md"
printf 'keep docs\n' >"$target/docs/existing.md"
before="$(fingerprint "$target")"
set +e
preview="$(bash "$INSTALLED/scripts/inspect-repository.sh" --target "$target" --lang en --module web-starter 2>&1)"
status=$?
set -e
[[ "$status" == 3 && "$preview" == *'STATE=CONFLICT_REVIEW'* ]] || fail 'installed conflict inspector did not stop'
[[ "$(fingerprint "$target")" == "$before" ]] || fail 'inspector changed target'
for decision in CANCEL PRESERVE SKIP DEFER; do
  output="$(bash "$INSTALLED/scripts/decision-handoff.sh" --decision "$decision" --target "$target" --lang en --module web-starter --initializer "$RUNTIME/scripts/init.sh" --validator "$RUNTIME/scripts/validate-harness.sh")"
  [[ "$output" == *'Mutation: none'* ]] || fail "$decision did not decline mutation"
  [[ "$(fingerprint "$target")" == "$before" ]] || fail "$decision changed target"
done
set +e
bash "$INSTALLED/scripts/decision-handoff.sh" --decision APPROVE_REPLACE_WITH_BACKUP --target "$target" --lang en --module web-starter --initializer "$RUNTIME/scripts/init.sh" --validator "$RUNTIME/scripts/validate-harness.sh" >"$WORK/rejected.log" 2>&1
status=$?
set -e
[[ "$status" == 2 ]] || fail 'incomplete approval must be rejected'
[[ "$(fingerprint "$target")" == "$before" ]] || fail 'rejected approval changed target'
printf 'PASS: installed conflict, cancellation, preservation and incomplete approval safety\nPASS: 54 language/module cases; 108 initializer/bundler executions\n'
