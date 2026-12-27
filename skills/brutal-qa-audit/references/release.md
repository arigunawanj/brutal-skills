# Performance, reliability, release and quality score

## Performance testing
Use authorized controlled environment only, explicit limits/stop conditions, synthetic traffic/no uncontrolled external APIs. Define business workload (arrival rate/concurrency/think time/test duration, geography/device/data size, cache/cold-start, representative transaction mix), baseline, SLO thresholds/latency percentiles/error rate/resource budgets derived from users and agreed requirements. k6 official performance thresholds reference https://grafana.com/docs/k6/latest/examples/get-started-with-k6/test-for-performance/ (checked 2026-12-27). Tools optional, e.g. k6/JMeter or existing harness; do not claim capacity based on one local benchmark. Distinguish smoke, baseline, load, stress/spike/soak only if safely authorized. No production load tests without scope. Record actual environment/version, test profile, error/failure, throughput, p50/p95/p99 only measured, resource metrics, sample counts; don't extrapolate unsupported scaling.
## Reliability/recovery
Test timeout, retry/idempotency, network interruption, offline, duplicate/out-of-order event, rollback, partial failure, migration, backup restore/failover (only isolated/authorized), consistency and incident path. Verify no unintended persistent state and correct status. Observability error/log/trace/correlation, monitor and alert owner, backup restore evidence, rollback/feature flag. Don't assert recovery solely from docs.

## Defect severity vs priority
S0 critical: confirmed core task impossible, severe data loss/integrity or safety/authorization failure; immediate escalation and no-go. S1 major: essential flow/critical user affected; significant release risk. S2 moderate with workaround; S3 minor/polish. Priority P0 immediate, P1 near release, P2 planned, P3 optional; context, frequency, impact and dependency; severity does not always equal priority. Unknown risk is investigation/blocker to approval, not confirmed defect. Bug report ID, build/environment, preconditions and safe repro, expected/actual, evidence, frequency, severity/priority, role/module, suspected cause labeled, acceptance and regression.
## Optional QA health score /100 (heuristic, not pass rate)
| Dimension | Weight |
|---|---:|
| Requirement and critical risk traceability | 15 |
| Functional scenario coverage and evidence | 20 |
| Business/data and integration/contract tests | 15 |
| Automated test quality and determinism | 15 |
| UX accessibility/platform reliability | 10 |
| Performance/recovery/AI evaluation where relevant | 10 |
| Defect triage and regression | 10 |
| CI/QA operational readiness | 5 |

Rate 0–10 with evidence (0–2 broken, 3–4 major gap, 5–6 partial, 7–8 adequate, 9–10 strong with meaningful evidence). If the dimension's essential question has no material evidence, mark UNKNOWN instead of assigning full weight to a small signal. Unknown/N/A excluded; coverage = assessed weights /100; below 50% no overall, below 80% provisional. Score=sum(rating×weight)/sum(assessed weights)×10, round once. Confirmed blocking S0 cap 40, blocking S1 cap 65; unknown core gate no-go/not tested regardless score, not fake defect. Do not combine code coverage or pass rate with this rubric.
## Release gate
| Gate | Evidence |
|---|---|
| Requirements and scope | Approved critical criteria, traceability, known risks |
| Critical user tasks | Actual conclusive pass and recovery; relevant role/device |
| Data/integration | Verified transaction invariants, safe sandbox and negative tests |
| Security/control | Verified applicable control tests or reviewed Security Audit |
| Nonfunctional | Applicable accessibility, platform, performance/recovery budgets |
| AI/MCP (if applicable) | Representative evals, correct tool effects, safe fallback |
| Regression and CI | Required suites pass, flakes/skips tracked, blockers retested |
| Ops/release | Rollback, migration/restore, monitoring and owner appropriate to stage |

PASS/FAIL/UNKNOWN/N/A; mandatory gates depend on stage and target release. GO only with sufficient evidence all mandatory pass, no blocking S0/S1, risks accepted by responsible user; LIMITED GO only scoped controlled pilot with risk mitigations and owner; For a requested release verdict, NO-GO if a mandatory gate fails or is unknown. NOT TESTED describes execution status when tests were not run; it never grants release. If no release decision was requested, report NOT TESTED without inventing a release verdict. Score does not override gates. Report risk exceptions (owner, expiry, mitigation), rollback and post-release monitored outcome, never deploy automatically. Regression compare same test, data, environment and oracle, label changed scope.
