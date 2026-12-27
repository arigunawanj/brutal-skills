# Risk, evidence, scoring and references

Check current official versions before asserting precise requirements. Baselines verified 2026-12-27: OWASP Top 10 2025 https://owasp.org/projects/top-ten (awareness, not exhaustive); OWASP ASVS 5.0.0 https://asvs.owasp.org/ (testable web requirements); OWASP API Security Top 10 project https://owasp.org/www-project-api-security/ (verify current release before use); FIRST CVSS v4.0 https://www.first.org/cvss/specification-document (technical vulnerability severity); OWASP Agentic Applications 2026 https://genai.owasp.org/resource/owasp-top-10-for-agentic-applications-for-2026/; MCP security/authorization references in agentic-ai.md. Use appropriate version and exact criterion where verified; never call a heuristic review ASVS certification. Regulatory/privacy requirements depend on jurisdiction/data/sector; verify current authoritative sources, request specialist review for legal/regulated claims.

## Evidence and severity
VERIFIED: low-impact controlled reproducible expected vs actual. OBSERVED: exact relevant source/config or documented evidence (description of impact may still be conditional). SUSPECTED: possible issue from scanner, incomplete path or hypothesis; do not report as confirmed. UNKNOWN: insufficient evidence. N/A: really irrelevant. Record confidence, access scope, role/tenant, build, time, reproducibility, data redaction. Scanner severity is not automatically business severity. Duplicate findings grouped by root cause while retaining affected areas. Do not lower severity because remediation easy.

P0 Critical: confirmed severe impact, e.g. uncontrolled broad access to sensitive data, significant unauthorized financial/administrative effects or critical integrity failure; block relevant release and escalate privately. P1 High: material security weakness with credible exposure/impact, release blocker if core/high-risk. P2 Medium: limited impact/preconditions or defense-in-depth gap; time-bound plan. P3 Low/Informational: minor hardening, hygiene or investigation. Unknown critical gate HOLD; not P0 unless proven. Use CVSS v4.0 only for concrete vulnerability when each metric supported with actual vector and official calculator/spec; not invent exact score for uncertain findings. Pair with business exposure, asset criticality, authorization prerequisites, existing controls, reachability and mitigation. Do not confuse CVSS with probability or business loss.

## Optional scoped control health /100 (heuristic only)
| Domain | Weight |
|---|---:|
| Threat model / ownership and trust boundaries | 10 |
| Identity, sessions and access control / tenancy | 20 |
| Application/API inputs, business rules and data | 20 |
| Privacy, secrets and cryptographic controls | 10 |
| Infrastructure/network/deployment | 10 |
| Supply chain and CI/CD | 10 |
| Monitoring, incident recovery and backup | 10 |
| Relevant integration/AI/tool trust boundaries | 10 |

Rate 0–10 with evidence; 0–2 failed fundamental controls, 3–4 major gaps, 5–6 partial, 7–8 adequate with gaps, 9–10 strong observed and tested. If the domain's essential control question lacks material evidence, mark UNKNOWN rather than counting its entire weight from one small signal. Unknown and N/A excluded; coverage = scored weight /100. If coverage <50%, no overall; below 80% provisional. Score = sum(rating × weight) / sum(scored weights) × 10. Confirmed P0 caps at 40; blocking P1 caps at 65; state cap. Critical unknowns block release irrespective score; never claim certification. Compare only same scope and risk profile.

## Gate
Required controls reflect product risk. PASS verified/documented sufficient for scope; FAIL observed or verified violation; UNKNOWN missing evidence; N/A genuinely not applicable. HOLD on critical required unknown/FAIL or active severe incident; remediation must be reviewed and retested. Limited pilot only with constrained safe scope, explicit controls and owner-approved risk exceptions. Report a scoped decision, not global safety.
