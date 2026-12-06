# Blinkit Delivery SLA Dashboard Specification

The dashboard supports the weekly operations review for Mumbai and Bengaluru. It covers simulated orders from 5 October to 1 November 2026. A delivered order meets the SLA when it takes 10 minutes or less. Cancelled orders are excluded.

## W1 Daily Trend

| Setting | Configuration |
|---|---|
| Data source | `daily_compliance.csv` |
| Columns | `order_date` as Exact Date, Continuous |
| Rows | `SUM(compliance_pct)` |
| Marks | Blue line, mark labels off |
| Filters and sort | No filter. Dates run in ascending order. |

The line shows 28 daily values. The first day was 5 October at 76.50%. The last day was 1 November at 73.91%. The lowest day was 31 October at 72.86%.

- **Point annotation** on 31 October — “Lowest daily compliance: 72.86% on 31 October 2026.”
- **Area annotation** over 26 October to 1 November — “Last 7 days (26 Oct–1 Nov): 76.14% compliance, down from 80.97% in the first 7 days.”

## W2 Cluster-Band Cells

| Setting | Configuration |
|---|---|
| Data source | `cluster_band_cells.csv` |
| Columns | `SUM(compliance_pct)` |
| Rows | `cell_label` |
| Marks | Bar. Put `SUM(compliance_pct)` on Label and `Bottleneck Status` on Color. |
| Colour | Red for `rank_overall <= 3`, grey for all other bars |
| Filters and sort | `city`, with Mumbai and Bengaluru selected by default. Sort `cell_label` by `SUM(compliance_pct)` ascending. |
| Annotations | None |

With both cities selected, W2 shows 24 bars. The highlighted bars are Whitefield - Lunch (42.63%), Andheri - Evening (48.49%) and Koramangala - Evening (59.54%). Eight of the 24 combinations fall below the 80% target.

## W3 Worst N

| Setting | Configuration |
|---|---|
| Data source | `cluster_band_cells.csv`, shared with W2 |
| Columns | `SUM(compliance_pct)` |
| Rows | `cell_label` |
| Marks | Orange bars with `SUM(compliance_pct)` on Label |
| Sort | `SUM(compliance_pct)` ascending |
| Filter | `cell_label` → Top tab → By field → Bottom `[Worst N]` by `SUM(compliance_pct)` |
| Parameter | `Worst N`, integer, default 3, range 3–7, step 1 |
| Annotations | None |

| Cluster–band combination | Compliance | N = 3 | N = 5 |
|---|---:|:---:|:---:|
| Whitefield - Lunch | 42.63% | Yes | Yes |
| Andheri - Evening | 48.49% | Yes | Yes |
| Koramangala - Evening | 59.54% | Yes | Yes |
| Powai - Evening | 74.26% | — | Yes |
| Powai - Lunch | 77.87% | — | Yes |

## W4 Category


| Setting | Configuration |
|---|---|
| Data source | `category_compliance.csv` |
| Columns | `SUM(compliance_pct)` |
| Rows | `category` |
| Marks | Bar. Put `SUM(compliance_pct)` on Label and `Category Highlight` on Color. |
| Colour | Red for `Fruits & Vegetables`, grey for the four other categories |
| Filters and sort | No filter. Sort `category` by `SUM(compliance_pct)` ascending. |
| Annotations | None |

| Category | Compliance |
|---|---:|
| Fruits & Vegetables | 62.40% |
| Household | 81.63% |
| Snacks & Beverages | 83.56% |
| Personal Care | 84.57% |
| Dairy & Bread | 84.74% |

## W5 Big Numbers

All three worksheets use `kpi_summary.csv`. Leave Columns and Rows empty. Use Text marks with 36-point bold labels. Append a literal `%` to each label because the source values are already on a 0–100 scale. These views have no filters, sort or annotations.

| Worksheet | Field on Marks → Text | Colour | Displayed value |
|---|---|---|---:|
| W5.1 Overall Compliance | `SUM(overall_compliance_pct)` | Red | 79.01% |
| W5.2 First 7 Days | `SUM(first_7_days_pct)` | Green | 80.97% |
| W5.3 Last 7 Days | `SUM(last_7_days_pct)` | Red | 76.14% |

## Dashboard layout and interactivity

Use a fixed size of 1200 × 768 pixels and a text box titled **Blinkit Delivery SLA Diagnostic**. Place the three W5 cards across the top in this order: Overall, First 7 Days, Last 7 Days. Place W1 across the middle. Place W2 on the bottom left, with W3 above W4 on the bottom right.

- **City filter.** Show `city` on the dashboard and apply it to W2 only. W3 shares W2’s source but ranks cells across both cities. Applying a city filter to that ranked list could leave fewer than N bars. W1, W4 and W5 use summary CSVs without a city field.
- **Click action.** Under Dashboard → Actions, use a Filter action with W2 as the source, W3 as the target and **Select** as the trigger. Under Selected Fields, map `cell_label` to `cell_label`. Set clearing the selection to **Show all values**.
- **Expected interaction.** With `Worst N` set to 3, clicking Whitefield - Lunch in W2 leaves one bar in W3 at 42.63%. Clearing the selection restores the three lowest bars.

## Five-point story

| Point | View | Caption | Annotation |
|---|---|---|---|
| 1 | Dashboard, focusing on W5 | 79.01% of delivered orders met the 10-minute promise. | — |
| 2 | W1 Daily Trend | Compliance fell from 80.97% in the first week to 76.14% in the last. | Use both exact W1 annotations written above. |
| 3 | W2 Cluster-Band Cells, both cities selected | 8 of 24 cluster–band combinations fell below the 80% target. | — |
| 4 | W3 Worst N, set to 3 with the W2 selection cleared | Whitefield–Lunch ranked lowest at 42.63%. | — |
| 5 | W4 Category | Fruits & Vegetables ranked lowest among the five categories at 62.40%. | — |