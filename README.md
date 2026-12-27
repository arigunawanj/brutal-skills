# Brutal Skills

**No yes-man. No fabricated evidence. Build the right thing, prove it works, protect it.**

An independent collection of portable agent skills by Ari Gunawan Jatmiko. Indonesian Gen Z by default: plain language, everyday analogies, explain jargon, show evidence and actionable next steps. Formal/audience-specific output adapts to context. Each skill is standalone, uses progressive-disclosure references, and can be installed independently. Roast decisions, never people.

| Skill | Version | Role |
|---|---|---|
| [Brutal Research](skills/brutal-research/SKILL.md) | 2.1.0 | Adversarial evidence-led market, pricing, GTM, vendor/AI and literature research, validation decisions |
| [Brutal Product Audit](skills/brutal-product-audit/SKILL.md) | 2.1.0 | Product strategy, domain logic, scope, business value, technology, launch readiness |
| [Brutal Security Audit](skills/brutal-security-audit/SKILL.md) | 1.1.0 | Defensive AppSec, API/tenancy, infrastructure, supply chain, Agent/MCP security and remediation |
| [Brutal QA Audit](skills/brutal-qa-audit/SKILL.md) | 1.1.0 | Risk-based testing, real execution, automation, domain cases, AI evals, regression and release gates |
| [Brutal Marketing](skills/brutal-marketing/SKILL.md) | 2.1.0 | Growth strategy, GTM, client acquisition beyond ads, paid media, Keyword Planner → SEO page/content mapping, organic/AI search, CRO, CRM lifecycle, MCP analytics, unit economics and decision reports |
| [Brutal Content](skills/brutal-content/SKILL.md) | 1.1.0 | Creative direction, roast, scripts, dynamic motion/illustration, A-roll/B-roll, storyboards, copy, cognitive design and retention experiments |
| [Brutal Code Review](skills/brutal-code-review/SKILL.md) | 1.1.0 | Diff/PR and architecture review, correctness, maintainability, AI code, performance and release risks |

Design Roast remains a separate project: https://github.com/arigunawanj/design-roast — visual, UX, cognitive design, content, and motion.

## Install

Use the skill CLI and select the relevant skills:
```sh
npx skills add arigunawanj/brutal-skills
```

Or clone and install all skills into the supported agent directories:
```sh
git clone https://github.com/arigunawanj/brutal-skills.git
cd brutal-skills
sh install.sh
```

Install into current project instead of globally (run the installer from the desired project; the script can retrieve its distribution archive):
```sh
sh /path/to/brutal-skills/install.sh --project
```

Install one specific skill:
```sh
sh install.sh --skill brutal-security-audit
sh install.sh --skill brutal-qa-audit
sh install.sh --skill brutal-marketing
sh install.sh --skill brutal-content
sh install.sh --skill brutal-code-review
```

The installer copies complete skill directories to Claude Code, Codex-compatible agents, Gemini CLI, and Antigravity paths (global/project); backs up existing same-name directories rather than deleting them; does not execute an audit. For Cursor, Copilot and Windsurf, copy the selected skill directories into your project's supported instruction context and reference the SKILL.md explicitly. For ChatGPT Projects, attach each selected SKILL.md plus relevant references/templates, and request it by name. Agent versions and discovery paths vary; check current tool docs. No claim of tested compatibility with every agent.

## How to use
- Research: "Pakai brutal-research. Validasi ide SaaS CRM untuk tim sales lokal dengan sumber terbaru, alternatif kompetitor, pricing, biaya AI, strategi distribusi, dan eksperimen validasi."
- Product: "Pakai brutal-product-audit. Audit MVP POS, logika bisnis, core flow dan readiness."
- Security: "Pakai brutal-security-audit. Review source dan konfigurasi project milik saya secara read-only; beri prioritas kontrol dan retest plan."
- QA: "Pakai brutal-qa-audit. Buat scenario, test case, dan risk matrix untuk checkout; jalankan hanya di staging yang diizinkan dengan data sintetis."

- Marketing: "Pakai brutal-marketing. Audit Google Ads dan CRM read-only; cocokkan qualified lead, closed-won, biaya dan conversion lag; buat rencana cari klien di luar ads, SEO/AI search, sales handoff, retention dan eksperimen 30 hari."
- Content: "Pakai brutal-content. Roast script Reels CRM ini, buat ulang hook, storyboard, VO, caption dan CTA, plus hipotesis retensi."
- Code Review: "Pakai brutal-code-review. Review diff checkout terhadap main; cari race, regression, error handling dan tes yang kurang; jangan ubah kode."

Recommended product workflow: Research -> Product Audit -> Design Roast (separate) -> implementation -> Code Review -> Security + QA Audit -> fix/retest -> release decision. Growth workflow: Research -> Marketing -> Content -> Design Roast if visual review needed -> measure qualified outcomes -> iterate. Skills can be used individually. No invented tests, metrics, market demand or security claims. No unauthorized testing or real side effects. Scoring is heuristic, not certification.

## Migration

Product Audit v2 contents copied from the original feature branch `feat/brutal-product-audit-v2` (commit e5a45e3301e81a2cfd4d00d4658f76d0f2d5a1fa), not merged there by this migration. Brutal Research v2.0 is maintained here in a standalone modular skill, migrated from its original repository. The legacy repository points to this source of truth. Original repositories and installation links are preserved; this is a new consolidated distribution, not a deletion or history rewrite. 
- https://github.com/arigunawanj/brutal-product-audit
- https://github.com/arigunawanj/brutal-research

## License
MIT
