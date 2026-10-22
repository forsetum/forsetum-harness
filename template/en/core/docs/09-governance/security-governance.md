# Security Governance

This policy applies to every project and every active module. It supports security decisions and verification; it does not guarantee that a system is secure.

## Security Baseline

During discovery, identify:

- Protected assets, data classification, sensitive personal or business data, and where secrets are stored or processed.
- Trust boundaries, users and service identities, privileges, and access-review needs.
- Untrusted inputs, outputs, file paths, commands, interfaces, and abuse or resource-exhaustion risks.
- External services, dependencies, suppliers, plugins, and other supply-chain exposure.
- Privacy, consent, retention, deletion, and safe logging requirements.
- Integrity, availability, backup/recovery, physical safety, and incident-response needs where applicable.

Apply least privilege, data minimization, secure defaults, and secret protection. Never copy credentials, private keys, or sensitive data into governance files, source, generated artifacts, or logs.

## Module-Specific Security Concerns

Assess every concern for the selected module. Tailor controls to the target project's facts and record a reason when a concern does not apply.

<!-- MODULE_SECURITY_START -->
*No module security metadata attached.*
<!-- MODULE_SECURITY_END -->

## Security Readiness and Review

1. Before `READY_FOR_PLAN`, assess the baseline and all selected-module concerns. Record assets, relevant risks, boundaries, and justified non-applicability.
2. Before `READY_FOR_IMPLEMENTATION`, map every applicable risk to an owner, control, and verification method. Keep the scope `NOT_READY` while material risks are unassessed or unresolved.
3. Record accepted residual risks and the human decision in `docs/08-reference/decision-register.md`. Revisit controls when scope, data, access, dependencies, or operational context changes.
4. Verify controls against actual target behavior and preserve evidence in relevant project documentation. Escalate suspected incidents through the project's approved response process.
