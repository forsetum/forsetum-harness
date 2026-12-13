#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
VALIDATOR="$ROOT/scripts/validate-harness.sh"
TMP="$(mktemp -d /tmp/forsetum-readiness.XXXXXX)"
trap 'rm -rf "$TMP"' EXIT

fail() { printf 'FAIL: %s\n' "$1" >&2; exit 1; }

make_target() {
  local target="$1" status="$2" evidence="${3:-}"
  mkdir -p "$target/docs/08-reference" "$target/docs/09-governance"
  for file in AGENTS.md README.md QUICKSTART.md backlog.md docs/INDEX.md \
    docs/08-reference/decision-register.md docs/08-reference/template-variables.md \
    docs/09-governance/plan-lifecycle.md docs/09-governance/security-governance.md; do
    printf 'fixture\n' >"$target/$file"
  done
  cat >"$target/docs/09-governance/implementation-readiness.md" <<EOF
## Current Readiness Status: \`$status\`

| Check | Requirement | Status | Evidence |
|---|---|---|---|
| Baseline confirmed | Required | [ ] | pending |
| Controls before implementation | Required | [ ] | pending |
$evidence
EOF
}

not_ready="$TMP/not-ready"
make_target "$not_ready" NOT_READY
printf 'Mission remains to be discovered: {{PROJECT_MISSION}}\n' >>"$not_ready/AGENTS.md"
bash "$VALIDATOR" --target "$not_ready" --mode instantiated >/dev/null 2>&1 \
  || fail 'NOT_READY scaffold with discovery placeholders should validate without asserting readiness'

plan_pending="$TMP/plan-pending"
make_target "$plan_pending" READY_FOR_PLAN
if bash "$VALIDATOR" --target "$plan_pending" --mode instantiated >/dev/null 2>&1; then
  fail 'READY_FOR_PLAN with incomplete required evidence was accepted'
fi

invalid_state="$TMP/invalid-state"
make_target "$invalid_state" 'draft READY_FOR_PLAN'
if bash "$VALIDATOR" --target "$invalid_state" --mode instantiated >/dev/null 2>&1; then
  fail 'validator accepted a readiness status inferred from a substring'
fi

implementation_pending="$TMP/implementation-pending"
make_target "$implementation_pending" READY_FOR_IMPLEMENTATION
if bash "$VALIDATOR" --target "$implementation_pending" --mode instantiated >/dev/null 2>&1; then
  fail 'READY_FOR_IMPLEMENTATION without plan evidence was accepted'
fi

implementation_ready="$TMP/implementation-ready"
mkdir -p "$implementation_ready/docs/plans"
make_target "$implementation_ready" READY_FOR_IMPLEMENTATION "| Controls | Required | [x] | done |\n"
sed -i.bak 's/\[ \]/[x]/g' "$implementation_ready/docs/09-governance/implementation-readiness.md"
cat >>"$implementation_ready/docs/09-governance/implementation-readiness.md" <<'EOF'
- Plan Document: `docs/plans/plan.md`
- Human Plan Approval: `APPROVED`
- Acceptance Criteria: `TESTABLE`
- Verification Commands: `RECORDED`
EOF
printf '# Approved plan\n' >"$implementation_ready/docs/plans/plan.md"
bash "$VALIDATOR" --target "$implementation_ready" --mode instantiated >/dev/null \
  || fail 'complete READY_FOR_IMPLEMENTATION evidence should validate'

check_claim() {
  local expected="$1" label="$2" result=0
  bash "$VALIDATOR" --target "$implementation_ready" --mode instantiated >"$TMP/result" 2>&1 || result=$?
  if [[ "$expected" == pass && "$result" != 0 || "$expected" == fail && "$result" == 0 ]]; then
    cat "$TMP/result" >&2; fail "$label (Bash)"
  fi
  if command -v pwsh >/dev/null 2>&1; then
    result=0
    pwsh -NoProfile -File "$ROOT/scripts/validate-harness.ps1" -Target "$implementation_ready" -Mode instantiated >"$TMP/result" 2>&1 || result=$?
    if [[ "$expected" == pass && "$result" != 0 || "$expected" == fail && "$result" == 0 ]]; then
      cat "$TMP/result" >&2; fail "$label (PowerShell)"
    fi
  fi
}
record="$implementation_ready/docs/09-governance/implementation-readiness.md"
cp "$record" "$TMP/global-record"
mkdir -p "$implementation_ready/docs/marketing"
printf '%s\n' '{{LAUNCH_DATE}}' >"$implementation_ready/docs/marketing/launch.md"
check_claim fail 'legacy global readiness must check all documents'
printf '%s\n' '- Scope Exclusion: `docs/marketing/launch.md` | Later release' >>"$record"
check_claim fail 'exclusions require a named scope'
printf '%s\n' '- Readiness Scope: `Billing rollout`' >>"$record"
check_claim pass 'unrelated document can be excluded with a reason'
grep -Fq 'Readiness scope: Billing rollout' "$TMP/result" || fail 'validator must report claim scope'
cp "$record" "$TMP/scoped-record"
for exclusion in 'docs/09-governance/security-governance.md' 'docs/plans/plan.md' 'docs/missing.md'; do
  cp "$TMP/scoped-record" "$record"
  printf '%s\n' "- Scope Exclusion: \`$exclusion\` | Deferred" >>"$record"
  check_claim fail "invalid exclusion $exclusion"
done
cp "$TMP/scoped-record" "$record"
printf '%s\n' '- Scope Exclusion: `docs/extra.md` |  ' >>"$record"
check_claim fail 'exclusion needs a substantive reason'
cp "$TMP/scoped-record" "$record"
printf '%s\n' '- Material Risk: `OPEN`' >>"$implementation_ready/docs/09-governance/security-governance.md"
check_claim fail 'an open material security risk blocks scoped readiness'
printf '%s\n' 'security assessment complete' >"$implementation_ready/docs/09-governance/security-governance.md"
printf '%s\n' '{{DEPLOY_OWNER}}' >>"$implementation_ready/docs/plans/plan.md"
check_claim fail 'an unresolved plan field blocks scoped readiness'
printf '%s\n' 'approved plan' >"$implementation_ready/docs/plans/plan.md"
sed 's/`APPROVED`/`PENDING`/' "$TMP/scoped-record" >"$record"
check_claim fail 'scoping cannot remove the human plan approval requirement'

printf 'PASS: readiness semantic fixtures\n'
