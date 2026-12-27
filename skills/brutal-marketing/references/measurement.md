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
