# Governance Workflow

The canonical workflow is:

```text
Understand → Analyze → Discover → Ask/Confirm Decisions → Readiness Gate
→ Plan → Ask/Confirm Plan → Implement → Verify → Document
```

| Stage | Purpose | Expected output |
|---|---|---|
| Understand | Frame the request and success condition | Scope and known context |
| Analyze | Inspect the existing project | Constraints and affected areas |
| Discover | Find missing facts | Evidence and open questions |
| Ask/Confirm Decisions | Resolve choices with the human | Recorded decisions |
| Readiness Gate | Check required conditions | Ready state or blockers |
| Plan | Describe the approved work | Reviewable implementation plan |
| Ask/Confirm Plan | Obtain explicit approval for the plan | Approved plan or revision request |
| Implement | Make approved changes | Updated project artifacts |
| Verify | Test outcomes and invariants | Verification evidence |
| Document | Record what changed and remains | Durable handoff |

The No-Invention Rule prohibits an agent from fabricating architecture,
requirements, or facts. Human decisions are authoritative. The Adaptive
Readiness Gate selects relevant requirements by module and domain rather than
forcing every project through unrelated checks.

Record the current workflow stage separately from readiness. `NOT_READY`,
`READY_FOR_PLAN`, and `READY_FOR_IMPLEMENTATION` describe whether the next
transition is allowed; they do not describe progress or completion. Plan
approval and an explicit instruction to execute are separate human decisions.
Every plan is a durable, indexed Markdown artifact with one canonical status,
scope, decisions, evidence, acceptance criteria, verification and rollback
steps, progress checkpoint, blockers, and next action. Before resuming one,
compare its checkpoint with the current repository and report relevant drift.

Forsetum is a framework for thinking and working; it does not override human
intent or approved scope. In a brownfield project, existing code,
configuration, data, and documented existing behavior are the factual
baseline. Forsetum templates
and tools are canonical only for behavior they generate, not for the target
project's facts. Without explicit `FULL_ALLOW` for a bounded scope, the agent
must obtain human approval before changing the target. Within that scope, it
may decide routine, non-destructive changes using secure-first and minimum
changes. Destructive actions always require explicit human approval for the
specific action. This approval gate applies before the affected target is
mutated.

When blocked, report observed evidence, impact, safe independent work, options
and trade-offs, a recommendation, the decision needed from the human, and the
condition that allows work to continue. Completion means the requested outcome
and evidence exist; passing a gate alone is not completion.

For discovery, the installed skill opens the compact expert index for the
operator's language, then reads details only for selected experts. The main
agent can combine expertise in one conversation; selecting an expert does not
add a scaffold module or authorize a change. Small tasks can use a short,
indexed note in the same workflow. The existing adoption preview and approval
gates still apply before target files are changed.
