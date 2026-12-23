# Business Problem

Retail businesses generate large volumes of transaction data across different customers, products, countries, and time periods. However, raw transaction data alone does not provide a clear understanding of overall business performance, customer purchasing behavior, or spending patterns.

Business users need answers to important questions such as:

- How is the business performing overall?
- Which customers contribute the most gross spending?
- How many customers are repeat buyers?
- Which customer segments require retention or re-engagement strategies?
- How dependent is the business on its highest-spending customers?
- Which products contribute the most to overall spending?
- Which customer countries contribute the highest gross spending?
- How does customer spending change across different time periods?

Answering these questions directly from large volumes of transaction data requires significant manual effort. Without a structured reporting solution, identifying purchasing patterns, spending concentration, customer retention opportunities, and business trends becomes difficult.

## Proposed Solution

The objective of this project was to transform raw retail transaction data into an interactive business intelligence solution that provides clear visibility into business performance and supports data-driven decision-making.

To achieve this:

- Retail transaction data was profiled, cleaned, and analyzed using Snowflake SQL.
- Customer purchasing behavior was analyzed through purchase frequency, spending, purchase volume, recency, and RFM segmentation.
- Customer spending concentration was evaluated using spending groups and decile analysis.
- A reporting layer was developed in Snowflake using fact and dimension views, along with a Customer Intelligence View.
- The reporting-layer CSV files and SQL-generated RFM segmentation results were imported into Power BI.
- Data modeling, DAX calculations, and interactive visualizations were implemented to support business reporting.
- Seven report pages were developed to provide different analytical perspectives on retail business performance.

## Expected Business Value

The final solution enables business users to:

- Monitor overall business performance through key performance indicators.
- Understand customer purchasing behavior and repeat purchase patterns.
- Identify high-value customer segments and potential retention opportunities.
- Evaluate customer spending concentration and associated business risks.
- Assess product performance and geographical spending concentration.
- Understand monthly and quarterly spending trends.
- Explore analytical findings through interactive filtering.
- Support business planning and informed decision-making.

By combining Snowflake SQL and Power BI, the project provides a structured reporting solution that transforms historical retail transaction data into meaningful business insights and actionable recommendations.
