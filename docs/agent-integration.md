# Working with the discovery skill

Invoke `$forsetum-harness` in Codex or `/forsetum-harness` in Claude Code from the adopter workspace. Supply the desired outcome, any constraints, and the relevant source documents.

> Add a sales report to our existing ERP. Read the report brief and the current transaction rules. Draft the scope and tell me which decisions you need from me.

The main agent looks up the relevant experts in a short language-specific index. A maintenance expert can identify the source of sale events and the behavior that must be preserved. A business expert can resolve the reporting implications of returns with the operator. Their shared output is one draft with citations, open decisions, risks, acceptance criteria and a verification method. The operator can revise it in chat.

For a correction to a CLI example, point to the example and the command definition. A single note can capture the observed mismatch, expected correction and how to check it. For a new session, point to the indexed checkpoint; the agent compares the cited sources with the recorded state and resumes at the next decision.

To adopt the resulting harness, ask for a preview. Choose the scaffold module separately from the discovery experts. Review path-level operations and any conflicts before authorizing writes. The skill and deterministic tools use the existing approval and rollback contract. See [governance workflow](governance-workflow.md).
