# Retail Business Insights

## Executive summary
- **Sales:** $2,297,200.86
- **Profit:** $286,397.02
- **Overall profit margin:** 12.47%
- **Distinct orders:** 5,009
- **Average order value:** $458.61
- **Distinct customers:** 793
- **Loss-making transaction rows:** 1,871 of 9,994 (18.7%)

## Data scope and limitations
The uploaded Sample Superstore file contains 9,994 rows and 21 original columns. The observed order-date range is 2014-01-03 to 2017-12-30. There are 0 missing cells and 0 exact duplicate source rows. Product costs, inventory, acquisition cost, returns and marketing spend are not supplied; therefore unit economics, stock efficiency and CAC/ROI cannot be calculated. RFM is a descriptive proxy using order recency, distinct-order frequency and revenue, not a validated customer lifetime value model.

## Findings in the requested structure

### 1. Which category is most profitable?
**Business Question →** Which category contributes the most profit?

**Analysis →** Aggregate transaction-level sales and profit by category.

**Actual Finding →** Technology has the highest total profit at $145,454.95, on sales of $836,154.03 (margin 17.40%).

**Interpretation →** This category is the strongest profit contributor in the observed dataset, though the result does not establish why.

**Recommendation →** Protect availability and service quality for its profitable product groups; validate margin at SKU level before reallocating spend.

### 2. Which subcategory underperforms?
**Business Question →** Which subcategory has the weakest total profit?

**Analysis →** Sum sales and profit by category and subcategory, retaining negative-profit rows.

**Actual Finding →** Tables (Furniture) has the lowest total profit at $-17,725.48; its sales are $206,965.53.

**Interpretation →** The subcategory is loss-making in aggregate despite recorded sales. The dataset does not include product cost components to isolate root causes.

**Recommendation →** Review SKU-level discounting, returns (not present in this file), fulfillment and supplier cost data before deciding assortment changes.

### 3. Which region is strongest and weakest?
**Business Question →** Where is profit strongest/weakest?

**Analysis →** Aggregate sales and profit by region and calculate weighted margin.

**Actual Finding →** West has the highest profit ($108,418.45); Central has the lowest ($39,706.36).

**Interpretation →** Regional profitability differs; sales volume alone should not be used as a performance proxy.

**Recommendation →** Compare product mix and discount distribution in the weakest region against stronger regions before applying interventions.

### 4. Do discounts relate to profitability?
**Business Question →** Are higher discounts associated with weaker profit?

**Analysis →** Group transactions into discount bands and compare summed profit and sales.

**Actual Finding →** No-discount transactions total $320,987.60 profit on $1,087,908.00 sales (29.51% weighted margin). The 21–30% band records -$10,369.28 profit on $103,226.70 sales (-10.05% margin), while the above-30% band records -$125,006.78 profit on $259,543.50 sales (-48.16% margin). The 11–20% band has $91,756.30 profit on $792,152.90 sales (11.58% margin).

| Discount band | Rows | Sales | Profit | Weighted margin |
|---|---:|---:|---:|---:|
| No Discount | 4,798 | $1,087,908.00 | $320,987.60 | 29.51% |
| 1–10% | 94 | $54,369.35 | $9,029.18 | 16.61% |
| 11–20% | 3,709 | $792,152.90 | $91,756.30 | 11.58% |
| 21–30% | 227 | $103,226.70 | -$10,369.28 | -10.05% |
| Above 30% | 1,166 | $259,543.50 | -$125,006.78 | -48.16% |

The analysis is descriptive and does not control for product mix or order characteristics.

**Interpretation →** Discount bands are observational groups; differences do not prove that discounts caused profit changes.

**Recommendation →** Test discount changes using controlled experiments or matched SKU/order cohorts; set guardrails using contribution profit rather than sales alone.

### 5. Customer and segment behaviour
**Business Question →** Which customer segments contribute revenue?

**Analysis →** Sum sales/profit and count distinct orders by customer segment; customer summary also includes distinct-order frequency and recency.

**Actual Finding →** Consumer is the largest sales segment at $1,161,401.34.

**Interpretation →** Segment sales contribution does not alone indicate profitability or future value.

**Recommendation →** Prioritize retention analysis using customer-level profit and repeat frequency; avoid treating high revenue as automatically high value.

### 6. Seasonal patterns
**Business Question →** How do sales and profit vary over time?

**Analysis →** Aggregate by calendar month and year; annual growth uses prior available year.

**Actual Finding →** Annual sales were $484,247.50 in 2014, $470,532.51 in 2015 (-2.83% YoY), $609,205.60 in 2016 (+29.47%), and $733,215.26 in 2017 (+20.36%). Annual profit growth was +24.37%, +32.74% and +14.24% respectively for 2015–2017. Monthly detail is in Monthly Trends.

**Interpretation →** Month-to-month variation may reflect seasonality, promotions, product mix or other factors not present in this dataset.

**Recommendation →** Use multiple years of monthly observations and annotate promotions/holidays before committing to seasonal inventory plans.

### 7. Shipping efficiency
**Business Question →** How efficiently are orders shipped?

**Analysis →** Shipping days = Ship Date − Order Date; see Cleaned Data for transaction-level values.

**Actual Finding →** Median shipping days: 4; mean shipping days: 3.96.

**Interpretation →** This measures elapsed time to ship date, not delivery time or service-level compliance.

**Recommendation →** Add promised delivery dates, actual delivery dates and carrier/service targets to measure on-time delivery.

### 8. Product profitability
**Business Question →** Which products contribute or destroy profit?

**Analysis →** Aggregate by product ID and name; rank by total profit.

**Actual Finding →** The most profitable product is Canon imageCLASS 2200 Advanced Copier with $25,199.93 profit. The lowest-profit product is Cubify CubeX 3D Printer Double Head Print at -$8,879.97. The top and bottom 10 are listed in Product Analysis.

**Interpretation →** Product-level totals can conceal individual transaction/discount variation.

**Recommendation →** Review the bottom products' discounts and transaction mix; validate cost and return data before pricing or assortment decisions.

## Methodology notes
- Overall margin = total profit / total sales (weighted).
- Total orders are distinct Order IDs; transaction loss count is row-based and is not the count of loss-making orders.
- Customer purchase frequency counts distinct Order IDs per customer.
- RFM scores are relative quintile scores within this dataset; cohort retention counts distinct customers by first-order month.
- Correlation and grouped differences are not causal evidence.
