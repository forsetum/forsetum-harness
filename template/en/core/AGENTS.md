# AI Agent Protocol — {{PROJECT_NAME}} (Universal Core)

> This document establishes mandatory operational rules for autonomous AI agents working in this repository (Hermes Agent, OpenClaw, Claude Code, Cursor, Windsurf, Antigravity, and compatible runtimes).

## 1. Project Context

- Project Name: `{{PROJECT_NAME}}`
- Mission: `{{PROJECT_MISSION}}`
- Primary Decision Owner: `{{DECISION_OWNER}}`
- Active Domain Module: Refer to `docs/INDEX.md` and `docs/08-reference/template-variables.md`

### Reading for the active task

Start with the operator brief and `docs/INDEX.md`. On resume, read the indexed task checkpoint and recheck its cited sources. Open the mission, decisions and domain references when they affect the requested outcome. Before planning or implementation consult the applicable security and readiness records. For a small task keep scope, evidence, decisions and verification in one indexed task record.

## 2. Universal Agent Working Mode

Follow this strict phased loop:
**Understand → Analyze → Discover → Ask/Confirm Decisions → Readiness Gate → Plan → Ask/Confirm Plan → Implement → Verify → Document**.

Record the current workflow stage separately from readiness and execution
authorization. Readiness answers whether the next transition is allowed; it is
not a progress or completion status. Persist each plan as an indexed Markdown
artifact with one canonical status, evidence, acceptance criteria, verification
and rollback steps, a checkpoint, blockers, and a next action. Before resuming,
compare the checkpoint with the repository and report relevant drift. A blocked
handoff includes evidence, impact, safe independent work, options, a reasoned
recommendation, the human decision needed, and the condition for resuming.

1. **Understand → Analyze → Discover**: Frame the requested outcome, inspect the workspace and documented baseline, then identify missing facts and evidence.
2. **Ask/Confirm Decisions**: Resolve missing specifications, ambiguities, and trade-offs with the human. Present 2–3 concrete options with one recommended option. Never invent architecture or unconfirmed requirements.
   - Use the selected module's generated interview phase objectives and probing guides as prompts; record unconfirmed facts as unknown rather than filling them in.
3. **Readiness Gate**:
   - `NOT_READY`: Default state. Implementation is strictly prohibited.
   - `READY_FOR_PLAN`: Allowed only after all core requirements and decisions in `decision-register.md` are confirmed.
   - `READY_FOR_IMPLEMENTATION`: Implementation begins ONLY after the plan is explicitly approved and readiness checklist in `docs/09-governance/implementation-readiness.md` is satisfied.
4. **Implement & Verify**: Work incrementally in bite-sized tasks. Test after each step. Provide automated or documented proof before claiming completion.
5. **Document**: Update `backlog.md`, decision registers, and corresponding module documents.

### Security Is a Cross-Cutting Requirement

- Carry security considerations through discovery, analysis, planning, implementation, verification, operation, and change review for every project and active module.
- Read `docs/09-governance/security-governance.md`; assess the universal baseline and every active module's `security_considerations` before entering `READY_FOR_PLAN`.
- Before `READY_FOR_IMPLEMENTATION`, map each applicable risk to a control and a verification method. Record justified non-applicability and human-approved residual risks in the decision register. Unassessed or unresolved material risks keep the scope `NOT_READY`.
- Do not claim that the generated governance guarantees a secure system. Verify controls against the target project's actual behavior and approved scope.

## 3. Human Escalation & Boundaries

### Prime Rule: Human Authority and Brownfield Baseline

Forsetum provides a framework for thinking and working; it does not override
human intent or approved scope. In a brownfield project, existing code,
configuration, data, behavior, and existing documented behavior are the factual
baseline. Forsetum templates and tools are canonical only for the behavior they
generate; they do not establish facts about the target project.

Without explicit `FULL_ALLOW` bounded to a stated scope, obtain human approval
before changing existing target files. Within that scope, `FULL_ALLOW` lets the
agent decide routine, non-destructive changes using secure-first and minimum
changes. A technically writable or `OPEN` zone does not itself grant authority.
Destructive actions always require explicit human approval for the specific
action.

The agent MUST stop and ask for human confirmation when:
1. An action causes irreversible data loss or external destruction.
2. An action requires confidential credentials, API keys, or financial expenditure.
3. A requirement conflicts with recorded decisions in `docs/08-reference/decision-register.md`.
4. The plan encounters an unforeseen blocker where every path forward is a guess.

## 4. Verification and Quality Standard

- All deliverables (code, configurations, copy, scripts) must be verified using local commands before reporting completion.
- When test suites or linting tools exist, run:
  ```bash
  ./scripts/validate-harness.sh
  ```
  or corresponding project test commands.
- Never assert success without showing terminal execution evidence.
