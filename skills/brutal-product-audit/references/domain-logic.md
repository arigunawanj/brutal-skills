# Domain logic and feature completeness audit

Do not audit feature lists in isolation. Map role → job → entry → preconditions → action → business rule → state transition → persistence/integration → feedback → recovery → done. Build a capability matrix: module, role, job, actual status (implemented/partial/missing/duplicate/dead/unknown), UI/API/data evidence, criticality, recommendation. A README or button does not prove working integration. A missing feature is not a defect unless essential to chosen job, obligations or safety. Test whole critical loops with representative data, role, history, and edge cases rather than CRUD screens.

## Business invariants
List rules that must always hold, source of truth, ownership and actor. For each lifecycle document permitted transitions, invalid actions, approval, time/date/timezone, reversal, retries, concurrency and reconciliation. Check required/optional fields, locale IDR/date/unit, rounding precision, unique identifiers, duplicate requests, validation on server not only UI, deletes and referential integrity, permissions, audit history, reporting totals, and status agreement across modules. For money, never use float assumptions; verify documented rounding/currency policy, ledger/reversal and reconciliation. Test two users changing same record, duplicate events, partial failure between systems, network timeout and retry, error and restore. Do not alter production records.

## Domain packs (select applicable, not a mandatory feature catalog)
| Domain | Critical loop | Questions and edge cases |
|---|---|---|
| CRM | Lead → assign → qualify → follow-up → opportunity → won/lost | duplicate contact, owner reassignment, pipeline transition, overdue next action, communication history, access per team, import/export, metrics reconcile, consent where applicable |
| POS | Select product/variant → add-on → total → payment → receipt → close shift | optional/required add-ons, distinct prices, quantity, tax/discount stacking and rounding, concurrent stock, split/partial payment where required, cancellation/refund, offline policy, duplicate payment, reconciliation/shift cash |
| Kos/property | Room availability → agreement → move in → bill → pay → renew/move out | overlapping leases, deposit, billing cycle/proration, partial payment, late/overdue status, maintenance, occupancy accuracy, receipt, refunds and role access |
| Finance/cash | Account → entry/transfer → reconciliation → reporting → adjustments | cash vs accrual if relevant, transfers not double-counted, installments/outstanding principal, budgeting and actuals, splits, currency and dates, correction history, duplicate MCP/webhook, balance/ledger consistency |
| E-commerce | Catalog → cart → checkout → pay → fulfillment → delivery → return/refund | variant stock reservation, promotion, shipping/carrier failure, payment webhook, order state, cancellation, partial fulfillment/refund, returns, inventory and financial reconciliation |
| Project/QA | Create issue → prioritize/assign → work → verify → close/report | dependencies, workflow transitions, estimates vs actual, time overlaps, status consistency, regression/test runs, client scope and access, export, milestones |
| HRIS/time tracking | Employee → attendance/leave/request → approval → report/payroll integration | timezone, shifts, identity/permission, location and privacy, corrections, missed punch, offline/retry, overtime policy verification, export reconciliation; do not assume legal compliance |
| Education/academy | Enroll → learn → practice → feedback → progress/completion | prerequisites, retry, assessment reliability, progress sync, retention, accessibility, pedagogy and Mayer via Design Roast if available; distinguish score from learning outcome |
| AI agent/MCP/automation | Intent → context → plan → tool/action → verification → recovery | consent/scope, ambiguous request, preview, idempotency, partial side effects, tool failure, provenance, audit and manual fallback; load ai-mcp.md |
| B2B multi-tenant SaaS | Onboard tenant → configure roles → use core module → bill/support/export | tenant boundaries, invitations, offboarding, entitlements, usage metering, billing cycle, data portability, onboarding and support |
| Marketplace | Discover → order/reserve → fulfill → payment/payout if applicable → dispute | inventory, cancellations, trust and moderation, cross-party permissions, ledger reconciliation, abuse, support, chargeback/settlement terms |
| Internal/custom software | Request → process/approve → output → audit/report | real operational SOP, role/approval boundary, exception escalation, migration, manual fallback, reporting accuracy and adoption vs existing process |

Infer no requirements solely from domain name. Ask about local rules, integration contracts and company policy if consequential; verify current sources for legal/regulated claims. Define minimal core loop and keep extras out of MVP unless evidence supports.

## Acceptance criteria examples
- POS: given valid product and add-on with explicit price, total reflects quantity, discount and add-on rules before charge; duplicate retry does not create two orders; payment unknown state can be reconciled; refund/cancel follows policy.
- CRM: assigned staff can log a follow-up and see next due date from same context, duplicate lead handling is defined, unauthorized role cannot access records outside scope.
- Finance/MCP: repeated idempotency key results in one entry; user sees recorded transaction ID and balance, correction leaves audit trace; timeout is unknown until verified, not "success".
Each example is a proposed test, not a claim about the audited product. Attach expected outcomes in Gherkin or plain language and test scope. Preserve invariants when proposing faster UX.
