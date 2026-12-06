# AI workflow log

## Original prompt

```text
Task
Draft a one-page decision report for the regional operations director.

Context
The data covers simulated Mumbai and Bengaluru deliveries from 5 October to 1 November 2026. The SLA counts deliveries of 10 minutes or less and excludes cancellations.

Verified result | Value | Evidence
Overall and weekly compliance | 79.01% overall, 80.97% first seven days, 76.14% last seven days, a fall of 4.83 percentage points | kpi_summary.csv
Cluster–band target and rankings | 8 of 24 below 80%. Whitefield–Lunch 42.63%, Andheri–Evening 48.49%, Koramangala–Evening 59.54% | cluster_band_cells.csv
Category comparison | Fruits & Vegetables 62.40%, Household 81.63% and next lowest | category_compliance.csv

Constraints
Use the verified figures as given. Do writing only and do not recompute results. Stay under 350 words. Treat recommendations as proposed actions. State that the cause is unknown and that daily rates are noisy at roughly 200 delivered orders per day.

Format
Use these headings: Headline, Audience and timeline, Data source and period, Decision required, What we found, Evidence, Recommendation, Next steps, and Limitations. Give each next step an owner role and a proposed due date.
```

## First-draft review

| First-draft wording | Issue | Change to the revision prompt |
|---|---|---|
| “Identify shifts for the Whitefield pilot.” | The task named a shift but gave the fleet lead no comparison group or measures to record. | “Ask the fleet lead to identify comparable lunch shifts and record delivered-order counts and on-time percentages for the pilot and baseline.” |
| “Bring the Koramangala promotion decision to the director.” | The task repeated the decision without specifying what evidence the city lead should bring. | “Ask the city lead to prepare a hold-or-expand recommendation using recent evening compliance, order volume and available staffing.” |

## Validation note

- **Title** — Blinkit delivery SLA decision report.
- **Sources** — `kpi_summary.csv`, `cluster_band_cells.csv` and `category_compliance.csv`.
- **AI usage** — ChatGPT drafted the report from the verified figures and helped revise the next steps.
- **Checks performed** — Compared the reported KPI values, all three bottleneck percentages and the two category percentages with the exports. Checked that the draft kept the proposed actions separate from the findings and included an owner and due date for each next step.
- **Changes made** — Added comparison shifts and measures to the Whitefield pilot. Specified what the city operations lead should bring to the Koramangala promotion review.
- **Analysis limits** — The data is simulated. Daily rates are noisy at roughly 200 delivered orders per day. The causes of delays and the effects of the proposed actions remain unknown.
