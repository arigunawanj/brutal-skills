# Review output
Start with actionable findings; if none, explicitly say none found within covered scope, not bug-free.
Finding format:
- [P0/P1/P2/P3] concise issue title — path:line range at ref (only verified lines; otherwise symbol/path).
- Evidence: observed code/test and execution path; class CONFIRMED (observed behavior or logically demonstrated from complete path), LIKELY (reasoned with missing condition), QUESTION (insufficient evidence).
- Trigger and expected vs actual; user/business consequence; introduced vs pre-existing/unknown.
- Minimal fix and regression scenario, tradeoff where necessary. Don't include secrets.
Severity: P0 catastrophic/irreversible or release-critical systemic failure; P1 material correctness/security/data-loss or critical-flow regression; P2 meaningful bounded flaw/maintenance risk; P3 minor polish/nit. Severity reflects consequence and likelihood, not personal preference. Questions/nits nonblocking unless corresponding material uncertainty prevents decision.
Then:
- Verdict/recommendation and why; gate and unresolved risks.
- Scope: base/head, files/flows inspected, exclusions and reason.
- Tests executed table: exact command, environment, outcome, limitations; distinguish NOT RUN, PASS, FAIL, BLOCKED. Suggested tests separate.
- Optional maintainability/architecture notes with concrete examples, incremental changes vs redesign cost, priority and owner.
- Verification after fix: expected behavior, regression test, migration/rollback considerations where relevant.
No score mandatory; if requested rate correctness, maintainability, performance, contracts, tests and operability with evidence, unknown separate and N/A reason. Never treat score as permission to merge.
