# Template Variables Register — {{PROJECT_NAME}}

> This registry catalogues all substitution variables used in this harness. Required variables must be filled during project instantiation.

## 1. Universal Core Variables

| Variable Name | Status | Description | Instantiation Value |
|---|---|---|---|
| `{{PROJECT_NAME}}` | Required | The human-readable title of the project | `{{PROJECT_NAME}}` |
| `{{PROJECT_MISSION}}` | Required | High-level goal and mission statement | `{{PROJECT_MISSION}}` |
| `{{DECISION_OWNER}}` | Required | Primary human stakeholder authorized to confirm decisions | `{{DECISION_OWNER}}` |
| `{{DATE}}` | Optional | Date of project instantiation | `{{DATE}}` |

---

## 2. Active Domain Module Variables

<!-- MODULE_VARS_START -->
| Variable Name | Module | Status | Description | Instantiation Value |
|---|---|---|---|---|
| *None* | Core | Active | No active module variables | N/A |
<!-- MODULE_VARS_END -->

## 3. Security Metadata (Not Substitution Variables)

Each manifest module defines a required `security_considerations` array. The bundler includes these domain-specific concerns in generated security governance and readiness documentation. These values are governance metadata, not project-specific secret or placeholder values.

For discovery, use the generated Module Persona and Interview Phases sections. Resolve facts from the project first and record human decisions that affect this task.
