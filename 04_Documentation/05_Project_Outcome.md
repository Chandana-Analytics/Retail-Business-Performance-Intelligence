# Project Outcome

The **Retail Business Performance Intelligence** project successfully transformed SQL-based customer behaviour analysis into an interactive Power BI reporting solution that provides a structured view of historical retail business performance.

The project extends the Retail Customer Behavior Analysis SQL project by integrating Snowflake reporting-layer CSV files and customer-level RFM segmentation results into Power BI.

## 1. Technical Outcomes

The completed project delivers:

- A cleaned dataset containing 805,549 transaction records.
- Nine SQL analytical outputs covering customer behaviour, segmentation, and spending contribution.
- Five reporting views developed in Snowflake.
- A structured Power BI data model containing nine tables and five relationships.
- 34 DAX measures organized into six display folders.
- Dynamic customer spending group and decile calculations.
- Interactive country and year filtering across applicable report pages.
- Seven Power BI report pages covering different aspects of retail business performance.
- Numerical reconciliation of key Power BI calculations against SQL reference results.

## 2. Analytical Outcomes

The completed analysis produced the following key results:

| Metric | Result |
|---|---:|
| Original Transaction Records | 1,067,371 |
| Excluded Transaction Records | 261,822 |
| Cleaned Transaction Records | 805,549 |
| Total Customers | 5,878 |
| Total Orders | 36,969 |
| Total Products (Distinct Stock Codes) | 4,631 |
| Total Quantity Sold | 10,706,167 |
| Total Gross Spending | £17,743,429.18 |
| Average Order Value | £479.95 |
| Average Orders per Customer | 6.29 |
| Repeat Customers | 4,255 |
| One-Time Customers | 1,623 |
| Repeat Customer Percentage | 72.39% |
| Top 20% Spending Contribution | 77.26% |
| Top 10% Spending Contribution | 63.93% |

## 3. Key Business Findings

### Year-End Spending Trends

October and November each recorded more than £1 million in gross spending in both 2010 and 2011, indicating recurring year-end spending patterns within the available analysis period.

### Repeat Purchase Behaviour

Approximately 72.39% of customers placed more than one order during the analysis period, highlighting the importance of repeat purchasing behaviour.

### High-Value Customer Contribution

The Champions segment represents 21.62% of total customers and contributes 67.98% of total gross spending, demonstrating the importance of retaining high-value customers.

### Geographical Spending Concentration

Customers assigned to the United Kingdom contribute approximately 82.98% of total gross spending, indicating a high concentration of business activity within a single customer market.

### Customer Spending Concentration

Approximately the top 20% of customers contribute 77.26% of total gross spending, while the highest-spending 10% alone contribute 63.93%, indicating a high dependence on a relatively small proportion of customers.

## 4. Business Recommendations

Based on the analytical findings, the following recommendations were developed:

- Plan inventory, staffing, and promotional activities around the observed October and November spending patterns.
- Encourage one-time customers to make repeat purchases through personalized offers and follow-up campaigns.
- Retain Champions and Loyal Customers through targeted loyalty benefits and re-engage At Risk customers through relevant campaigns.
- Explore potential growth opportunities in EIRE, the Netherlands, Germany, and France while maintaining the existing United Kingdom customer base.
- Protect spending by retaining high-value customers and increasing spending among other customers to reduce concentration risk.

## 5. Business Value

The completed dashboard enables business users to:

- Monitor overall business performance through executive KPIs.
- Understand customer purchasing behaviour and repeat purchase patterns.
- Identify high-value customer segments and potential retention opportunities.
- Evaluate customer spending concentration and associated business risks.
- Analyze product performance based on gross spending, orders, and quantity sold.
- Assess geographical spending concentration.
- Explore monthly and quarterly spending trends.
- Support business planning through interactive reporting, analytical findings, and recommendations.

Instead of manually reviewing hundreds of thousands of transaction records, users can explore summarized business information through a structured and interactive reporting solution.

## 6. Analytical Interpretation

The project analyzes historical retail transactions from 1 December 2009 to 9 December 2011.

Spending figures represent gross spending from retained transactions rather than net revenue after returns and cancellations.

Repeat purchase classifications and RFM segments describe customer behaviour within the available analysis period. They do not establish current customer loyalty or confirmed customer churn.

Geographical analysis is based on assigned customer countries, and product counts represent distinct stock codes, including non-merchandise entries.

Customer spending groups and deciles represent approximate customer proportions, particularly when filters produce small customer populations.

The business recommendations are based on observed historical patterns and represent potential opportunities rather than guaranteed future outcomes.

## 7. Final Project Outcome

By combining **Snowflake SQL** for data preparation and customer behaviour analysis with **Power BI** for data modelling, DAX calculations, and interactive reporting, the project demonstrates a complete end-to-end data analytics workflow.

The final solution transforms historical retail transaction data into meaningful business information, measurable analytical findings, and actionable recommendations that support informed business decision-making.