# Blinkit delivery SLA diagnostic

## 1. Decision and stakeholders

Each week, the regional operations director must decide where to add riders or store staff, or where to hold back new-customer promotions. The review covers Mumbai and Bengaluru. A **cluster** is a group of stores in one area. An **hour band** is a part of the day. For example, Whitefield at lunch is one cluster–band combination that the director can act on.

The director owns the compliance KPI. The other responsibilities below are proposed roles for this simulated project.

| Stakeholder | Interest | Influence | Quadrant | Action and ownership |
|---|---|---|---|---|
| Regional operations director | Cares a lot | Can approve or change the work | Manage Closely | Owns the official compliance percentage and target. Review the lowest-performing clusters and agree on actions each week. |
| Dark-store managers | Care a lot | Can change store staffing | Manage Closely | Check whether the flagged hours match local operations and identify staffing options for those hours. |
| Rider-fleet lead | Cares a lot | Can change rider assignments | Manage Closely | Check rider availability for the flagged cluster and shift before proposing a reassignment. |
| Data team | Cares a lot | Can approve the reporting calculation | Manage Closely | Owns the official order-status and delivery-time records in this exercise. Reconcile the dashboard's delivered and on-time counts with these records. |
| Finance team | Cares less about the weekly detail | Can approve or block extra spending | Keep Satisfied | Share the location, shift and expected cost when an action requires extra budget. |
| Customer-support team | Cares a lot | Cannot change staffing or approve the analysis | Keep Informed | Share the weekly list of flagged clusters and ask whether complaints mention the same hours. |

## 2. Discovery questions and playback

| Original question | Open-ended replacement | Why change it? |
|---|---|---|
| Do you want a bar chart or a line chart? | What decision do you need to make when you see that deliveries are slipping? | Choosing a chart first hides the decision it needs to support. |
| Should it be real-time? | How often can your team change a staffing or promotion plan, and when do you need the figures? | A yes-or-no answer gives little information about when the team can act. |
| Do you need every late order listed? | When a city misses the target, what detail would help you choose where to act first? | Asking for individual orders assumes the team already knows where to investigate. |

**Playback.** You asked for a live dashboard of every late order. Today you see a single weekly figure per city, and complaints often reach you before you know which stores are struggling. You can make changes at the weekly review. We will show which clusters miss the promise at which times, how many deliveries those percentages represent, and which product categories have lower compliance. That gives you a starting point for discussing rider cover, store staffing and promotions.

## 3. Ask → Need → Build

| What the director asked for | What she needs to decide | What we will build |
|---|---|---|
| Real-time monitoring | Whether performance changed enough to discuss at the weekly review | A daily trend with an overall figure for the first and last seven days. |
| Every late order | Which area and shift to investigate first | A table that ranks cluster–band combinations by on-time percentage and shows delivered-order counts. |
| Coverage across all stores | Where a city-wide staffing or promotion decision could miss a local problem | A city filter on the cluster–band view and a separate comparison across product categories. |

**Need statement.** The regional operations director needs to identify underperforming clusters and hour bands weekly so that she can target rider cover, store staffing or promotion changes where deliveries most often miss the promise.

## 4. KPI definition

| Field | Definition |
|---|---|
| Name | Sub-10-Minute Compliance |
| Definition | Percentage of delivered orders that arrive in 10 minutes or less. Exactly 10 minutes counts as on time. |
| Question answered | For the selected place and period, what percentage of delivered orders met the 10-minute promise? |
| Formula | 100 × number of delivered orders with `delivery_minutes <= 10` ÷ total number of delivered orders in the same group and period. Calculate from order counts at each level. |
| Counted on | One delivered order, identified by `order_id`. Exclude cancellations from both counts. A group with zero delivered orders has no measurable percentage. |
| Date used | `order_date` |
| Cut by | City, dark-store cluster, hour band and product category. Assess the target for each cluster paired with each hour band. Track the trend by day. |
| Target | At least 80% in every cluster–band combination. |
| Deadline | End of the next quarter. |
| Starting point | Pending Part B, Task 3(a). Enter the overall percentage for the four-week dataset, rounded to two decimals. |
| Owner | Regional operations director |
| Source | `orders` table in `blinkit_sla.db`. Use `dark_stores` for city and cluster, and `hour_bands` for the time band. |

**Boundary note.** An order delivered at exactly 10 minutes meets the promise. Changing the rule to `< 10` would remove that order from the on-time count while keeping it in the delivered count. After Part B, record both overall figures here: **10 minutes or less** ___% and **strictly under 10 minutes** ___%.

## 5. Decision log

The dates below record when the rules were documented for this exercise. The director's position follows the supplied scenario. No stakeholder interviews were conducted.

| Date recorded | Decision | Roles aligned in the exercise | Why it matters |
|---|---|---|---|
| 2026-12-05 | Count a delivered order as on time through minute 10, inclusive. Exclude cancellations. | Regional operations director as KPI owner and analyst implementing the fixed SLA rule | Everyone uses the same numerator and denominator when checking the result. |
| 2026-12-05 | Review cluster–band performance weekly against the 80% target. | Regional operations director, who specified the weekly decision cycle, and analyst designing the review | The team can identify a specific shift and area when considering changes. |

## 6. Out of scope

| Item | Reason |
|---|---|
| Live alerts for individual orders | The director can adjust the operating plan at the weekly review. |
| Proving that a rider shortage, a promotion or slow picking caused a delay | The simulated orders do not record rider supply, promotion exposure or picking time. The analysis can identify where to investigate. |
