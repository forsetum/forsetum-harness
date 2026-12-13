# Public product decisions

| Decision | Status | Rationale |
| --- | --- | --- |
| GitLab `iddevops-lab/forsetum-harness` is canonical; GitHub `forsetum/forsetum-harness` is the public downstream. | Confirmed direction; cutover pending. | One reviewed source of product changes. |
| Product source, builders, templates, runtime and validation are self-contained. | Confirmed. | Development and installation must not depend on unpublished sources. |
| Publish only deliberately public product history; retain existing private history separately. | Confirmed. | Public distribution must not expose unpublished context. |
| Synchronize only approved main commits and individual approved release tags, with exact source and destination observations. | Confirmed. | Narrow, reviewable one-way updates without rewriting history. |
| Import GitHub contributions for review in GitLab before downstream publication. | Confirmed. | Preserve authorship while keeping a single canonical integration flow. |
| Require all four supported GitHub environment results for the exact cutover candidate and keep existing review protections. | Activation gate pending. | Local checks cannot establish remote compatibility or authorization. |
| Correct main through reviewed forward reverts; never replace published release tags. | Confirmed. | Recover without destroying shared history. |
| Every bootstrap includes a universal security baseline and required module-specific `security_considerations`; risk assessment gates `READY_FOR_PLAN`, and controls plus verification gate `READY_FOR_IMPLEMENTATION`. | Confirmed (D-030, 2026-10-22). | Security is part of the generated governance for every domain; this adds no scanner or security guarantee. |
| Discovery starts from the operator brief, selects one primary expert and only adds complementary experts for specific gaps; the main agent applies them in one conversation. Brief preparation may use a concise indexed note for small tasks. | Confirmed (D-034, 2026-12-10). | Persona guidance supports evidence-based governance drafting without loading every expert document or creating additional bootstrap modules. |
| The supported product matrix is Linux Bash 4+, Windows Git Bash, Windows PowerShell 5.1, and Windows PowerShell 7; macOS is not a supported target or CI release gate. | Confirmed by product owner (2026-12-13). | Validation should gate only platforms the project offers and maintains. |

See the [synchronization runbook](repository-sync.md) for activation prerequisites,
identity checks, maintainer credentials and evidence boundaries.
