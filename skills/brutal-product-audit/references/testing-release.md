# User experience, QA and release gates

## UX walkthrough (not a design beauty contest)
Use actual authorized app/staging or local repo preview when possible. Identify roles and 1–3 critical tasks: inputs/preconditions, expected business outcome, start/finish, happy path, alternate path, error/recovery, permission and representative device. Record actual task success, steps, clicks/taps, repeated input, screens, errors and measured time only if measured. Screenshot-only: observed affordance, hierarchy, density/terminology, duplicate information; runtime/actions/other viewports/keyboard/motion not verified. Flow proposal is not measured result.
Audit information architecture, user mental model, affordance, clear CTA, contextual labels/validation, status/loading/empty/error/success/offline, retry/cancel/back/draft preservation, undo, search/filter, shortcuts/bulk operations for frequent work; avoid excess modal and duplicate input without deleting context/safeguards. Test responsive 375/768/1440 or actual target viewport, touch, keyboard, zoom, reflow and tables; use Design Roast for granular visual/cognitive/content review if available.
Apply current WCAG 2.2 AA web criteria where applicable (https://www.w3.org/TR/WCAG22/, checked 2026-12-27), verify specific criterion and exception. Combine automated accessibility checker with manual keyboard, focus, labels/semantic structure and assistive tech if available; never claim full conformance from automated checks. Note tool availability and actual tests.

## QA matrix
Record scenario ID, role/tenant, fixture/precondition, steps, expected, actual, pass/fail/not run, evidence, severity, owning module. Cover highest-risk invariant and happy/negative/edge paths, integration timeout/retry, cancellation, concurrency/duplicate events, state refresh, permission boundary, data reconciliation, migration, responsive/accessibility. Use existing unit, integration, API contract, e2e/Playwright, visual and accessibility tests; performance and security testing only authorized controlled environments. No fabricated runs or coverage percent. Test quality/determinism and failure cases, not just line coverage. Use synthetic data; no real charges, sends, deletions, exploit attempts or customer impact.

## Release gates (scope to stage/risk)
| Gate | Minimum relevant evidence |
|---|---|
| Product/outcome | Stage-appropriate validation, definition of done and target role; pilot hypotheses explicit |
| Core workflow | Critical user jobs succeed end-to-end with tested recovery and roles |
| Functional/domain integrity | Business invariant, data/reconciliation, critical edge cases checked |
| Security/privacy | Required controls verified for risk; no known open critical issue; scoped unknowns reviewed |
| AI/automation (if applicable) | Relevant evals, permissions, tool safety, manual fallback, budget and failure handling |
| QA/reliability | Critical tests pass, known risk documented, performance measures and error limits where appropriate |
| Ops/deployment | Build, migration, config, monitoring, alerts and owner, backup restore, rollback/recovery demonstrated for relevant environment |
| Support/commercial | Onboarding/support owner, pricing/billing/terms and user communication where applicable |

Use PASS / FAIL / UNKNOWN / N/A and evidence link; declare which gates are mandatory for requested release and why. For idea stage use hypothesis/validation gates, not production checklist. For prototype no production certification. For pilot document limited users, reversible steps, monitoring, exit conditions and what is not production-ready. Production SHIP only with required gates pass, no blocking P0/P1, approved mitigations and defined owners. A score never replaces gate evidence; unknown required gate means HOLD, not a fabricated defect. Assess release rollback/feature flag, migration compatibility and fallback; no live deployment unless explicitly requested.
For improvement permission, implement smallest scoped fix, preserve invariants, permission and migration safety; test against acceptance criteria, report files changed/test outcomes/unverified. Regression compare same task/environment/data/rubric; repeat tests, label new scope and remaining risks.
