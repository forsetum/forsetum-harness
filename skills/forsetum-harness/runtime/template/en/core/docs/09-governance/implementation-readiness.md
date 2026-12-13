# Adaptive Implementation Readiness Gate — {{PROJECT_NAME}}

> Readiness checkpoint governing the transition between project discovery, planning, and active execution.

## Current Readiness Status: `NOT_READY`

- Allowed States: `NOT_READY` (Default blocker), `READY_FOR_PLAN`, `READY_FOR_IMPLEMENTATION`.
- State transitions require all matching checklist criteria to be verified.
- Record the workflow stage and execution authorization separately from this readiness value.
- `READY_FOR_PLAN` allows plan authoring. `READY_FOR_IMPLEMENTATION` requires an approved plan, testable acceptance criteria, and recorded verification commands. Neither value authorizes execution by itself.
- Record completion as evidenced progress; do not add a completion value to the readiness states.

## Scope of a readiness claim

A ready claim covers the whole project by default. To claim readiness for one workstream, add a line such as ``- Readiness Scope: `Billing rollout` ``. Documents remain in scope unless this record explicitly excludes them. Use one line per excluded document, for example ``- Scope Exclusion: `docs/marketing/launch.md` | Campaign scheduling belongs to the next release``. Use the exact repository-relative path and record the reason.

The mission, core governance and reference documents, and the active plan always apply. The variable registry can retain its placeholder definitions. Record each open material risk in the security assessment with ``- Material Risk: `OPEN` `` and describe its impact and owner. Close the assessment with evidence and record the human decision for any accepted residual risk. Check every required field and readiness criterion for the named workstream before making the claim.

---

## 1. Universal Readiness Checklist (All Projects)

| Check Item | Requirement | Status | Evidence / Notes |
|---|---|---|---|
| Project Mission Defined | `docs/00-overview/mission.md` complete | [ ] | Stated in mission.md |
| Decision Owner Confirmed | `{{DECISION_OWNER}}` identified | [ ] | Recorded in decision-register.md |
| Core Variables Instantiated | Required core variables in `template-variables.md` filled | [ ] | Checked in template-variables.md |
| Protocol Understood | Agent working mode in `AGENTS.md` acknowledged | [ ] | Verified in AGENTS.md |
| Initial Verification Clean | Baseline script execution passes without error | [ ] | Terminal output logged |
| Security assessment completed before planning | Security baseline and every active module concern assessed; non-applicability has a reason | [ ] | Evidence and risks recorded in `security-governance.md` |
| Controls and verification defined before implementation | Applicable risks map to controls and verification; material residual risks have a recorded human decision | [ ] | Evidence in security-governance.md and decision-register.md |

---

## 2. Active Domain Module Readiness Checklist

<!-- MODULE_READINESS_START -->
| Check Item | Module | Requirement | Status | Evidence / Notes |
|---|---|---|---|---|
| *None* | Core | No active domain module checklist attached | [x] | Core only |
<!-- MODULE_READINESS_END -->

## Plan evidence for `READY_FOR_IMPLEMENTATION`

- Plan Document: `TBD`
- Human Plan Approval: `PENDING`
- Acceptance Criteria: `NOT_REVIEWED`
- Verification Commands: `NOT_RECORDED`
