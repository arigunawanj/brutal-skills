# Risk-based testing strategy and evidence

Reference: ISTQB CTFL v4.0 overview https://istqb.org/certifications/certified-tester-foundation-level-ctfl-v4-0/ (checked 2026-12-27) provides context for risk-based approaches, lifecycle and clear defects. Adapt to actual project; not certification. Requirements traceability, verification vs validation, test levels and suitable techniques. Read project docs and approved criteria; if inconsistent, ask or label assumption; don't silently treat current implementation as oracle.

## Test design
Identify workflow and business invariants, actors and integrations. Make risk register: risk ID, requirement/job, impact, likelihood/exposure, severity if failure, confidence and test priority. Rank qualitatively. Typical high-risk: financial/stock/data integrity, lost updates, access, mandatory action, external side effect, AI tool action, migration/restore.
Select levels:
- Unit: pure calculations/invariants/validation/error branches.
- Component: rendering/interactions and boundary contract.
- Integration: service + real test DB/queue/adapter, transaction persistence and rollback.
- Contract: interface/schema compatibility, producer/consumer expectations, versioning, failure semantics.
- E2E: critical user job UI→backend→persistent/verifiable outcome; few high-value tests, not entire business rules duplicated.
- Exploratory: charter, timebox, observations and discoveries, reproducible evidence.
- Specialized: accessibility, visual, performance, security control tests, device compatibility, reliability, AI evals and UAT.
Choose test technique:
- equivalence partitions + boundaries (valid/invalid/extreme/null; locale/date/rounding)
- decision tables (permissions/pricing/promo/approval combinations)
- state transition (allowed/disallowed, duplicate/out-of-order, cancellation)
- pairwise where multiple configuration factors; don't claim full coverage.
- property/metamorphic (invariants across generated inputs or transformations), deterministic seed and reproducible minimal case.
- concurrency/retry/recovery under authorized safe conditions.
- exploratory heuristics for unfamiliar workflows, interruptions, alternate paths.
Each test has ID/requirement/risk, level/type, priority, precondition, data, steps, expected outcome incl state/no unintended side effects and cleanup. Define test environment version, synthetic fixtures, clocks/timezone, role, provider mock/sandbox, clean state. For AI define rubric and probabilistic eval, not exact output equality when multiple valid outputs. Scope test cases by user risk, not count targets.

## Evidence and traceability
Results: PASS (oracle met), FAIL (observed mismatch), BLOCKED (prerequisite unavailable), SKIP (deliberately omitted and reason), NOT RUN (planned), UNKNOWN (unavailable). Record actual output/trace and timestamp, environment/commit, tool/version/command and exit code. For screenshot/design only, requirements gaps and proposed tests; no runtime result. Code static review is observed, not executed test. A failing test may be defect in product, test, data or environment; triage first.
Metrics: planned/executed/pass/fail/blocked/skipped/not-run with consistent counting; executed = pass+fail for conclusive cases (report attempted separately if blocked), pass rate = pass/(pass+fail) with denominator and sample; requirement coverage = requirements with mapped tests / in-scope requirements (design) and with executed conclusive tests / in-scope (execution), separately critical risk coverage. Code line/branch/function coverage only actual report, never equate 70% with quality. Flake rate definition and run sample explicit. No arbitrary industry thresholds, proposed targets based on risk and existing SLA/team.
