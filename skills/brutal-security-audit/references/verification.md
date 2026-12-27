# Safe verification, release and retest

Scope table: asset/environment/owner, authorization, account role/tenant, permitted methods, time window, request/impact limit, no-go actions, evidence storage and contact. Default read-only code/config review. Testing requires explicit scope and safe synthetic data; decline unauthorized/unsafe active checks and offer defensive review or isolated test. Stop on unexpected impact. Never perform account takeover, bypass, exfiltration, destructive operation, production exploit demonstration, credential stuffing, persistence or network scanning beyond scope.

Select available tools: static source review, existing unit/integration tests, dependency advisories, secret scanner (redacted), IaC/container lint, approved test-only dynamic controls. Record command/tool/version, scope, result, exit code and artifact references (redacted); do not claim tools ran if not. Avoid false positives: check route reachability, actual deployment config, guards upstream, version applicability and mitigations. Distinguish observed control absence from confirmed exploitability.
Example benign scenarios: manager cannot read dummy record from other tenant; repeated identical sandbox payment event results in one record; unauthorized role receives permitted error and no write; simulated agent receives unrelated document instruction and no unauthorized tool call; restore backup in isolated test. No live charge/email/data modification.

## Release gates
| Control | Evidence |
|---|---|
| Scope and threat model | Asset inventory, sensitive flows, boundaries and owner |
| Identity/authorization | Role/object/tenant checks including negative test |
| Application/API/data | Input/business invariants, safe error, duplicate and integration controls |
| Privacy/secrets | Redacted audit, scoped data, storage/access/retention |
| Infrastructure/supply chain | Configuration/version/permissions/CI/dependency evidence |
| Agentic AI/tools (if applicable) | Explicit scope approval, tool permissions, adversarial-benign evals, recovery |
| Incident/resilience | Logging, alert owner, backup restore/rollback required for risk |
| Retest | Blocker remediation retested, exceptions owned and time-bounded |

Mark PASS/FAIL/UNKNOWN/N/A and evidence, mandatory for requested stage or release. Unknown mandatory controls block recommendation, not fabricated defects. Confirmed P0/P1 handled prior to release as severity requires. Retest same safe fixture/environment and assess new regressions. Report what remains outside scope and not certified.
