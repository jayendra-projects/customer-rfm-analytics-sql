# Customer RFM & Loyalty Analytics (SQL)

BigQuery SQL analysis of Smart Stream's customer and transaction data, examining behaviour across loyalty tiers (Bronze, Gold, Silver, None) and building an RFM (Recency, Frequency, Monetary) segmentation to identify high-value and at-risk customer micro-segments.

## Loyalty tiers don't behave the way you'd expect

**Bronze, the mid-tier, is the most active segment by frequency; Gold, the top tier, has the shortest tenure of any group.** Loyalty status alone doesn't predict engagement or value.

<p align="center">
  <img src="images/01-loyalty-tier-comparison-cluster.png" width="800" alt="Cluster of four charts: total spending, purchase frequency, average order value and average discount by loyalty tier">
</p>

- **Non-members drive the most total revenue ($783k)** despite having no loyalty status, but they're also the most price-sensitive: highest coupon usage and the steepest average discount (20.46%).
- **Bronze customers transact most often** (12 transactions/customer) and post the highest average order value ($144), a genuinely high-value, high-frequency segment.
- **Gold customers have the shortest average tenure (24.46 months)**, despite strong order values, suggesting they're newer, premium-attracted buyers rather than long-term loyalists.

<p align="center">
  <img src="images/02-tenure-by-loyalty-tier.png" width="650" alt="Bar and line chart of customer count and average tenure by loyalty tier">
</p>

Silver customers show the longest average tenure (26.53 months) but the lowest frequency and AOV, a classic "still around, but disengaged" profile.

## Segmenting by attachment and behaviour

Combining relative attachment (value signals) with repeat-purchase intensity places each tier in a distinct quadrant:

<p align="center">
  <img src="images/04-bivariate-segmentation.png" width="750" alt="2x2 bivariate segmentation matrix: Bronze as composite loyal, Gold as constrained loyal, Silver as disloyal, None as specious loyal">
</p>

- **Bronze (Composite loyal)**: high repeat purchase and high value together, the strongest combination on the board.
- **Gold (Constrained loyal)**: value signals present, but behaviour and tenure haven't caught up yet.
- **Silver (Disloyal)**: long tenure hasn't translated into frequency or value.
- **None (Specious loyal)**: transacts near the median, but only because of discount dependence, not genuine engagement.

## Gender differences in contribution, not satisfaction

Satisfaction is essentially identical between genders (female 2.95 vs male 2.96 out of 5), but the underlying contribution pattern differs:

<p align="center">
  <img src="images/03-gender-spending-comparison.png" width="750" alt="Bar charts comparing total spend and average order value by gender">
</p>

Female customers contribute **62% of total spend** across nearly double the transaction volume of male customers, while male customers post a slightly higher average order value ($143.22 vs $140.04). Women represent a larger, more frequent customer base; men make fewer but marginally higher-value purchases.

## RFM micro-segmentation

Beyond loyalty tier, RFM cell-level analysis pinpoints where the real value concentrates:

| RFM Cell | Customers | Profile |
|---|---|---|
| 511 | 74 | Recent, high frequency, high spend, the most populated high-value cell |
| 455 | 68 | High engagement, strong spending |
| 555 | 53 | Top-tier across all three RFM dimensions |
| 144, 155, 211 | Small | Low frequency/recency, at-risk or disengaged |

This confirms that loyalty tier is a useful broad lens, but RFM segmentation surfaces the specific customer groups worth prioritising for retention versus reactivation.

## Recommendations

1. **Build tier-specific pathways rather than a one-size-fits-all loyalty program**: reward Bronze's activity with bundles, give Gold experiential retention perks to extend tenure, position Silver as referral-driving "community champions," and shift Non-members from discount dependence toward low-cost subscription bundles.
2. **Use chatbot engagement as a Gold-tier upsell channel**: Gold customers are the most digitally engaged (3.22 chatbot interactions/person) but this channel is currently under-leveraged for cross-selling.
3. **Target RFM cell 511 and similar high-value cells directly** for retention investment, rather than relying on loyalty tier alone.
4. **Address the dataset gaps identified**: no demographic data beyond gender, no web/app behavioural data, no post-purchase or CLV data, all of which would sharpen segmentation further.

## Methodology

- **Data quality and preparation**: checked for nulls across required fields; built a cleaned transaction view (SQL)
- **Product performance analysis**: unique customers and transaction volume by product
- **RFM analysis and segmentation**: calculated recency, frequency and monetary scores per customer and combined them into segment cells (SQL)
- **Customer engagement analysis**: layered loyalty tier, gender, referral likelihood and tenure over the RFM base (SQL + written analysis)
- **Manual bivariate segmentation**: qualitative 2x2 classification of loyalty tiers by attachment and behavioural intensity

## Tools & techniques

`SQL` `Google BigQuery` `RFM Analysis` `Customer Segmentation` `Cohort Analysis` `Data Quality Assessment`

## Repository contents

- [`customer_rfm_analysis.sql`](customer_rfm_analysis.sql): full SQL script covering data quality, cleaning, product performance, RFM calculation, segmentation and engagement analysis
- [`RFM-Full-Report.pdf`](RFM-Full-Report.pdf): full written report with all findings, tables and recommendations
- `images/`: charts referenced above
