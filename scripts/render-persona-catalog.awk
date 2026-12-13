# Input is one filtered, canonically formatted template manifest.
# The caller creates the language-specific output directory.
function label(en, id) { return language == "en" ? en : id }
function value(line) {
    sub(/^[[:space:]]*("[^"]+": )?"/, "", line)
    sub(/",?$/, "", line)
    gsub(/\\"/, "\"", line)
    gsub(/\\\\/, "\\", line)
    return line
}
function cell(s) {
    gsub(/[|]/, "&#124;", s)
    return s
}
function heading(title) { print "\n## " title "\n" > detail }
BEGIN {
    catalog = output "/index.md"
    print "# " label("Discovery personas", "Persona discovery") "\n" > catalog
    print "| ID | " label("Expertise", "Keahlian") " | " label("Use for", "Kegunaan") " |" > catalog
    print "| --- | --- | --- |" > catalog
}
{
    # Windows Git checkouts may convert canonical LF files to CRLF.
    sub(/\r$/, "")
}
/^  "modules": \{/ { modules = 1; next }
modules && /^  \},?$/ { modules = 0; next }
!modules { next }
/^    "[a-z0-9-]+": \{/ {
    module = $0
    sub(/^    "/, "", module)
    sub(/": \{$/, "", module)
    detail = output "/" module ".md"
    section = description = title = ""
    next
}
/^      "description": / { description = value($0); next }
/^      "persona": \{/ { section = "persona"; next }
section == "persona" && /^        "title": / {
    title = value($0)
    print "# " title "\n\n`" module "`" > detail
    print "| [" module "](" module ".md) | " cell(title) " | " cell(description) " |" > catalog
    next
}
section == "persona" && /^        "role_description": / { print "\n" value($0) > detail; next }
section == "persona" && /^        "target_user_title": / {
    print "\n- **" label("Audience", "Pengguna") "** — " value($0) > detail; next
}
section == "persona" && /^        "domain_context": / {
    print "- **" label("Domain", "Domain") "** — " value($0) > detail; next
}
section == "persona" && /^        "deliverable_title": / {
    print "- **" label("Deliverable", "Hasil kerja") "** — " value($0) > detail; next
}
/^        "decision_owner_roles": \[/ { section = "owners"; heading(label("Decision owners", "Pemilik keputusan")); next }
section == "owners" && /^          "/ { print "- " value($0) > detail; next }
/^      "interview_phases": \[/ { section = "interview"; heading(label("Discovery questions", "Panduan wawancara")); next }
section == "interview" && /^          "name": / { print "### " value($0) "\n" > detail; next }
section == "interview" && /^          "objective": / { print value($0) > detail; next }
section == "interview" && /^          "probing_guide": / { print value($0) "\n" > detail; next }
/^      "domain_guardrails": \[/ { section = "guardrails"; print "## " label("Domain guardrails", "Batasan domain") "\n" > detail; next }
section == "guardrails" && /^        "/ { print "- " value($0) > detail; next }
/^    \},?$/ { close(detail) }
