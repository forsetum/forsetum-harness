# Plan Lifecycle

## Separate workflow stage, readiness, and authorization

Record the current workflow stage separately from readiness and authorization
to execute. Readiness (`NOT_READY`, `READY_FOR_PLAN`, or
`READY_FOR_IMPLEMENTATION`) only answers whether the next transition is
permitted. It does not describe progress or completion. Approval of a plan and
an explicit instruction to execute are separate human decisions.

When the first plan is prepared, choose one stable plan directory for this
repository and add it to `docs/INDEX.md`. Store every plan there as a Markdown
artifact. The artifact is the single canonical source for that plan's status;
indexes and backlog entries link to it and summarize its status.

## Required plan record

Each plan records:

- objective, context, scope, and evidence;
- confirmed decisions and unresolved assumptions or unknowns;
- acceptance criteria and verification commands;
- rollback approach and risks;
- current workflow stage, readiness, approval, and execution authorization as
  separate facts;
- task progress, last checkpoint, blockers, and next action.

Update the plan and its index entry when its status or checkpoint changes.
Record the date, change summary, evidence, and human or agent role responsible
for the update. Do not make understanding the plan depend on chat history or an
agent identifier.

## Resume a plan

Before continuing a plan from another session or agent:

1. Read the plan and its linked decision and evidence records.
2. Inspect the current repository and relevant command outputs.
3. Compare current facts with the last checkpoint.
4. Report any drift that affects planned actions, and refresh affected evidence
   before continuing.
5. Continue from the recorded next action and update the checkpoint.

## Blocker handoff

When work cannot safely continue, report:

```text
Blocker:
Evidence observed:
Checks already performed:
Impact and blocked stage/scope:
Safe independent work:
Options and trade-offs:
Recommendation and reason:
Human decision or information needed:
Condition for resuming:
```

Distinguish observed facts from hypotheses. Do not invent a resolution or mark a
blocker resolved without evidence. Continue independent work only when it does
not depend on the blocked decision or change.
