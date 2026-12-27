# Functional, domain, API, state and data test packs

Select by product job and approved rules; examples are tests to design, not defects or mandatory features. Verify backend/data not just visual outcome. Use synthetic fixtures/sandbox payment, no actual charges, sends or third-party tests.

| Domain | Critical success and negative cases |
|---|---|
| POS | Add product + variants/add-ons/prices, qty and discount rules, stock and total consistency, payment/sandbox duplicate event, cash/shift and receipt/refund according to policy; concurrent last item, invalid add-on, timeout before/after commit, rounding and reconciliation |
| CRM | Lead create/duplicate/assign, qualifying pipeline state, next follow-up, history, owner/team access, import/export, filters and reports; lost/won transitions, reassignment permissions |
| Property/kos | Availability, no overlap, move in/out, agreement effective dates, deposit, prorated bill, partial payment, renewal, occupancy and reporting; canceled booking/late dates according to rules |
| Finance | Income/expense/transfer/instalment/budget, split and currency/rounding, corrections/reversal/audit history, duplicate request/MCP retry, ledger/saldo reconciliation; do not double count transfer |
| Ecommerce | Cart variant stock, promotion, checkout/payment sandbox, fulfillment/return/refund, payment/ship failed or out of order, cancel/retry, inventory/reconciliation |
| Project + QA | Issue/sprint/status, assignment/dependency, time estimate/actual, overlap rules, QA runs and report; reopened bugs/regression, permissions/client visibility |
| HRIS | Clock/shift/timezone, leave/approval, identity/role, location policy, missed punch/correction, offline sync; privacy and report accuracy under company rules |
| Education | Enroll, lesson prerequisites, quiz attempts/feedback, completion/progress sync, resume, accessibility; score correctness independent of actual learning outcome |
| AI/MCP | Intent to validated arguments, user permission, preview/approval, tool call, verified persisted state, timeout/retry with idempotence, manual fallback; load ai-evals |
| Multi-tenant SaaS | Signup/tenant/invites, roles and entitlements, subscription lifecycle sandbox, usage and export, separate data/search/cache/jobs, offboard; test synthetic roles and tenant boundary only |
| Marketplace | Multiple parties/roles, reservation, payment/payout sandbox, disputes, cancellations according to rules, abuse and data boundaries |
| Internal tools | Real workflow/SOP, approval/audit, exception escalation, migration/reporting/export, repeated tasks and operational fallback |

## API / integration
Check request and response schema, required/default/null fields, error codes and error schema, pagination/filter/sort, content type, locale/timezone/currency, idempotency and retries, allowed vs prohibited state transitions, auth and authorization with synthetic role/tenant, contracts across versions, duplicate/out-of-order integration messages, timeouts, partial failure and rollback/reconcile. No real secrets. Distinguish mock from sandbox contract and production; no third-party server testing without authorization.
## Data
Use isolated test DB and fixtures, assert persistent state, constraints, transaction/invariants, unique references, atomicity, concurrency/conflicts, migrations against representative sanitized shape, rollback/restore, audit history, reports reconciled with fixtures. Verify missing/duplicate/eventual state with appropriate eventual assertions, not arbitrary sleeps. Don't alter live data.
## UX / accessibility
Task completion happy/negative, loading/empty/error/success/offline, cancel/back/retry, no input loss unless specified, keyboard and focus, touch, validation and useful error, responsiveness across target devices. Use WCAG 2.2 specific criteria official https://www.w3.org/TR/WCAG22/ (checked 2026-12-27) for web. Automated axe and visual review do not prove conformance. Check actual native devices when possible; emulation != real. Preserve safeguards even if fewer clicks desirable.
