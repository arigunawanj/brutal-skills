# Marketing measurement and economic reality
## Instrumentation
Build event dictionary: event name, user intent, trigger, dedup key, source, owner, consent, expected payload (no unnecessary PII), validation query, status. Differentiate click, form start, successful submit, qualified lead, booked demo, attended demo, closed-won, payment captured, fulfillment, refund/chargeback, renewal. Never call a WhatsApp click a sale.
Compare ad dashboard vs analytics vs CRM/order ledger by matching date basis, timezone, currency, attribution window/model and identifiers; show unmatched and unknown separately. Look at event multiplicity, cross-domain flows, self-referrals, internal traffic, bot traffic, test conversion and delayed import. Recent cohorts are immature; investigate conversion lag. Offline/enhanced conversions only after policy, permission, data minimization and configuration checks. Never infer that modeled conversion = observed conversion.
## Unit economics
Show numerator/denominator, source, period, population, assumptions and sample size. Zero denominator -> undefined.
- CTR = clicks/impressions; CVR = defined conversions/eligible sessions or clicks (state which).
- CPL = spend/leads; CPQL = spend/qualified leads; CAC = acquisition cost/new paying customers (state media-only vs fully loaded).
- ROAS = attributed revenue/ad spend; net ROAS = attributable net realized revenue/ad spend (define discounts/refunds/cancellations, exclude tax as appropriate); attribution is not causal.
- Contribution before ads = realized net revenue minus variable COGS, fulfillment, payment, service costs; contribution after ads subtracts media spend. Break-even ROAS = 1/contribution margin fraction before ads, if positive and definitions align.
- Pipeline: lead-to-qualified, qualified-to-demo, demo-to-win, acquisition cost, sales cycle, response lag and realized revenue. Avoid equating pipeline value to cash.
- Retention: cohorts by activation or purchase date, repeat rate, revenue churn, GRR/NRR where appropriate, margin-adjusted cohort LTV and payback; don't use speculative LTV as fact.
Run sensitivity cases for costs, CVR, lead quality, cancellations and sales capacity; clearly label modeled. No automatic scale on high ROAS with one sale or on CTR alone. For Shopee/ecommerce reconcile cancelled and fulfilled orders, platform subsidy vs seller expense, fees, shipping, inventory and contribution per SKU.
## Experiments
Pre-state hypothesis, baseline, smallest meaningful effect, comparison/randomization unit, primary outcome, guardrails, duration/lag, minimum sample or uncertainty plan, maximum spend and stop criteria. Avoid overlapping changes and repeated peeking; report confidence intervals where valid, otherwise directional evidence and confounds. Holdouts or geo tests if feasible; attribution comparisons alone cannot prove incrementality. For low-volume B2B use qualitative funnel evidence and staged learning, not false statistical certainty.
## Official starting points (recheck at execution)
- Google Ads conversion delay: https://support.google.com/google-ads/answer/6239119
- Google Ads enhanced conversions: https://support.google.com/google-ads/answer/9888656
- Google Tag Manager enhanced conversions setup (April 2026 unified setting noted by provider; verify account rollout): https://support.google.com/google-ads/answer/13262500
- Google Analytics docs: https://support.google.com/analytics/
- Platform-native policies and documentation for current features; do not assume a UI setting exists.

## Reverse target planning (simulasi, bukan forecast)
Start with target paid/fulfilled customers or realized revenue and actual average net order/deal value. Work backward through each conditional stage:
- required paid deals = target net revenue / net revenue per deal (round up); qualified leads = deals / observed qualified-to-won rate; raw leads = qualified / raw-to-qualified rate. For each denominator state period, cohort, sample and definitions; if zero, unknown, or unstable show scenarios not false precision.
- estimated media spend = required raw leads × media CPL OR required qualified leads × CPQL; don't double count. Fully loaded acquisition includes sales/marketing labor and other costs (define allocation).
- Example purely hypothetical: 100 raw leads, 20 qualified, 4 paid deals, Rp2m ad cost. CPL Rp20k, CPQL Rp100k, media CAC Rp500k. An alternate campaign with CPL Rp10k but only 1 paid deal for same spend (200 raw leads) has media CAC Rp2m. Cheap leads may be expensive customers. No industry benchmark implied.
- Margin example: gross attributed sales Rp5m, cancellations Rp2m, realized net revenue Rp3m (assuming no other discounts), variable COGS/fees/fulfillment Rp2.1m, ad spend Rp1m. Gross ROAS 5x, net ROAS 3x, contribution before ads Rp0.9m, after ads -Rp0.1m. Break-even ROAS 1/0.3 ≈ 3.33x on aligned net definitions. Doesn't include fixed costs or other attribution channels; not a real account.
- SaaS: use observed monthly contribution/customer and churn/retention cohorts; payback = CAC / monthly contribution only if stable and positive; otherwise show cohort cumulative contribution. Don't assert infinite LTV from small/zero churn or count MRR as collected cash.
## KPI hierarchy and decision examples
North Star is business value (e.g., fulfilled contribution, closed-won acquired accounts, activated paying users or retained revenue), choose stage/capacity aware. Leading metrics: relevant visits, qualified lead/activation and speed-to-lead; lagging: realized contribution, CAC, renewal/churn. Guardrails: refunds, cancellations, low-quality lead rate, unsubscribe, capacity/support and cash budget. CTR/CPC are diagnostic, not ultimate targets. Compare same definitions and mature cohorts; use data source of truth per metric.
Use KPI dictionary: KPI | exact formula | numerator/denominator | data source | cadence | target (approved vs proposed) | owner | caveat.
Forecast ranges using explicit input assumptions; no forecast unless uncertainty visible. If actual vs target diverges, decompose volume × conversion × net value (or spend × efficiency), account for mix/seasonality, diagnose not blame. Prioritize experiments with evidence/impact/effort/time-to-learn/downside, not arbitrary scores. Use holdouts where practical; small samples report descriptive uncertainty, not causal lift.
