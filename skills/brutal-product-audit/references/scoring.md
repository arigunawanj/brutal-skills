# Stage-aware score, triage and verdicts

## Scorecard (100)
| Dimension | Weight |
|---|---:|
| Product strategy, problem and market evidence | 15 |
| Essential capabilities, business rules and workflows | 20 |
| User flow, usability and accessibility | 15 |
| Technical architecture and maintainability | 10 |
| MVP focus and scope discipline | 10 |
| Security, privacy and data integrity | 10 |
| Business model/value, growth and sustainability | 10 |
| Reliability, QA and release/operational readiness | 10 |

The same weights remain for comparability; adapt evidence expectations to stage and role. For internal tools assess time/error/cost/adoption impact rather than sales. For AI-heavy products evaluate cost/AI outcomes in business, tool/permission in security, failure/recovery in reliability; do not create extra double-weighted category. Provide separate qualitative AI gate. For idea/prototype, score readiness of hypotheses and stage-appropriate material evidence, not live performance. Mark execution dimensions N/A only if genuinely irrelevant to the current-stage assessment; mark U if relevant but uninspected or lacking evidence. Always assess the requested target release separately: any mandatory target-stage gate without evidence is UNKNOWN, even when a current-stage score dimension is N/A.

For each dimension rate integer 0–10: 0–2 fundamental failure, 3–4 major gap, 5–6 adequate but significant improvement, 7–8 strong verified/observed evidence with remaining gaps, 9–10 exceptional stage-appropriate evidence and no significant unresolved issue. No higher rating simply for attractive visuals. Give one-line finding refs, evidence status and relevant scope. Use N/A (not relevant) or U (unknown/not inspected) if no material evidence; both excluded from normalization, but distinguish in table. If dimension's main question cannot be answered, mark U instead of giving entire weight for one small signal. A brief/screenshot alone cannot establish market demand, real workflows, technical controls or readiness.

Coverage = sum weights scored / 100, report numerator and percentage. Score = sum(rating × weight) / sum(weights scored) × 10; round only once. If coverage <50%, no overall numeric score; give dimension findings and limits. If coverage <80% or core workflow/market assumptions remain unvalidated for requested stage, label **Provisional**. Never compare different stages or coverage as improvement. For scoped audit show only relevant dimensions and do not imply whole product score. A projected score is a labeled hypothesis only.

Severity:
- P0 confirmed critical task impossible, loss/corruption of significant data, severe access/security failure, or unsafe/irreversible transaction/agent failure. Release blocker. Cap 40.
- P1 confirmed major problem in essential workflow, high user harm or significant mandatory reliability/privacy gap. Core-flow P1 cap 65.
- P2 important friction, manageable risk or valuable improvement.
- P3 optional improvement/appearance.
Unknown critical gate = hold/validate readiness, not fabricated P0. Apply lowest confirmed cap once; state raw and capped score. Score bands 0–39 Not ready, 40–59 Rough, 60–74 Significant fixes, 75–89 Solid, 90–100 Strong. Ratings and caps are heuristic, not a certified instrument.

## Verdict is separate from score
Choose after considering stage, risk and evidence:
- VALIDATE: idea/market/customer assumption unproven; test before building/scaling.
- SIMPLIFY: core job diluted by excess scope; repair cutline.
- IMPROVE: core value plausible/evidenced but fixes needed; give target and proof.
- HOLD: requested launch fails or lacks critical required gate evidence; specify blocker or unknown and how to resolve.
- SHIP (limited/pilot or production, specify scope): only when required gates PASS from evidence, no open confirmed P0 or blocking P1, unknown noncritical items documented with owner and mitigation. Stage-appropriate controlled pilot may have restrictions.
- PIVOT: verified evidence invalidates key thesis and alternative direction needs validation; not based on taste.
- KILL/DEFER: evidence indicates inadequate value/viability or superior alternative after proper validation. Do not infer from absence of evidence, single anecdote, UI quality or low provisional score.

For LIVE products verdict may be HOLD EXPANSION, fix/rollback affected feature, or improve in place; do not demand shutting down without verified proportionate reason.

## Priority
Sort first P0/P1 confirmed and critical investigation, then impact × frequency × confidence vs effort/dependencies (qualitative, no false precision). For each use decision KEEP, FIX NOW, SIMPLIFY/MERGE, ADD IF REQUIRED, REMOVE, DEFER, INVESTIGATE; require evidence/justification, user outcome, owner role, acceptance criteria and test. Define MVP cutline and Now/Next/Later/Never, do not add everything in domain packs. Distinguish one-off fixes and risky rewrites. Reassess when new evidence changes decision.
