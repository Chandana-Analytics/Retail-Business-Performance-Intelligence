# Report Pages

## Overview

The Retail Business Performance Intelligence report contains seven pages, including six analytical pages and one business insights and recommendations page.

Each page addresses specific business questions through KPIs, interactive visualizations, and analytical summaries.

## 1. Executive Overview

### Objective

Provide an executive-level summary of overall retail business performance.

### KPIs

- Total Sales
- Total Orders
- Total Customers
- Average Order Value
- Total Quantity Sold

### Visualizations

- Monthly gross spending trend.
- Top products by gross spending.
- Gross spending by customer country.

### Filtering Options

- Country
- Year

### Business Value

Helps business users monitor overall performance, understand historical spending trends, identify high-performing stock codes, and evaluate geographical spending contribution.

## 2. Customer Intelligence

### Objective

Analyze customer purchasing behaviour, repeat purchase patterns, and customer-level performance.

### KPIs

- Total Customers
- Repeat Customers
- Repeat Customer Percentage
- One-Time Customers
- Average Orders per Customer
- Average Quantity per Customer

### Visualizations

- Top seven customers by gross spending.
- Customer purchase classification distribution.
- Customer performance summary table.

### Filtering Options

- Country

### Analytical Considerations

Customer classifications are based on distinct invoice counts within the available historical analysis period.

Customers with one distinct invoice are classified as one-time customers, while customers with more than one distinct invoice are classified as repeat customers.

Repeat purchasing behaviour does not necessarily indicate confirmed customer loyalty.

### Business Value

Supports customer engagement strategies by identifying high-value customers and opportunities to encourage repeat purchases.

## 3. Customer Segmentation

### Objective

Analyze customer segments generated through RFM analysis performed in Snowflake SQL.

### KPIs

- Champions
- Loyal Customers
- Big Spenders
- Potential Loyalists
- At Risk Customers
- Lost Customers
- Regular Customers

### Visualizations

- Customer segment distribution.
- Gross spending by customer segment.
- Top 20 customers by lifetime gross spending.

### Filtering Options

- Country

### Analytical Considerations

RFM scores and customer segment assignments are based on the complete historical analysis period.

Country filtering changes the customers included in the displayed results without recalculating their original RFM scores.

Lost Customers represent historical inactivity based on RFM classifications rather than confirmed customer churn.

### Business Value

Supports customer retention, engagement, and prioritization strategies by identifying high-value customers and customer groups requiring attention.

## 4. Customer Spending Contribution

### Objective

Evaluate how gross spending is distributed across customers and identify the level of spending concentration.

### KPIs

- Top 20% Customers
- Top 20% Gross Spending
- Top 20% Spending Contribution
- Top 10% Spending Contribution

### Visualizations

- Customer spending contribution by decile.
- Customer spending contribution by spending group.
- Cumulative spending contribution by decile.
- Detailed customer spending decile table.

### Filtering Options

- Country
- Year

### Analytical Considerations

Dynamic DAX calculations reproduce the customer allocation methodology of SQL NTILE(5) and NTILE(10).

Customer rankings, spending groups, deciles, and contribution percentages are recalculated according to the selected country and year.

Spending groups represent approximate customer proportions, particularly when the selected customer population is small.

Visual interactions are configured to preserve the complete spending distribution within the selected filter context.

### Business Value

Helps identify dependence on high-spending customers, evaluate customer concentration risk, and support strategies for increasing spending across the wider customer base.

## 5. Product Intelligence

### Objective

Evaluate product performance based on gross spending, units sold, and order volume.

### KPIs

- Total Products
- Gross Spending
- Units Sold
- Orders

### Visualizations

- Top 20 Products by Gross Spending (table).
- Best Selling Products (Units Sold) (bar chart).
- Most Frequently Ordered Products (bar chart).

### Filtering Options

- Country
- Product Search

### Analytical Considerations

Product counts represent distinct stock codes rather than exclusively physical merchandise products.

Non-merchandise stock codes retained in the cleaned dataset are included in the analysis.

Representative product descriptions are assigned using the most frequently occurring description for each stock code.

### Business Value

Supports product performance evaluation, inventory planning, and identification of high-performing stock codes based on historical purchasing activity.

## 6. Time Intelligence

### Objective

Analyze historical spending trends, monthly growth, and quarterly business performance.

### Visualizations

- Monthly Gross Spending Comparison (table).
- Month-over-Month Gross Spending Growth (%) (column chart).
- Quarterly Gross Spending Trend (column chart).
- Data Period Note explaining incomplete reporting periods.

### Filtering Options

- Country
- Year

### Analytical Considerations

The available dataset covers December 2009 to December 2011.

The first available month does not have a previous-month reference within the dataset.

December 2011 is excluded from the monthly growth chart because the dataset ends on 9 December 2011.

Its recorded gross spending remains available in the monthly comparison table.

Incomplete calendar quarters are excluded from the quarterly spending chart.

### Business Value

Helps identify historical spending patterns and supports inventory, staffing, and promotional planning during periods of increased purchasing activity.

## 7. Insights and Recommendations

### Objective

Summarize the major analytical findings and translate them into practical business recommendations.

### Report Sections

- Executive Summary
- Key Insights
- Business Recommendations

### Key Analytical Areas

- Year-end spending trends.
- Repeat purchase behaviour.
- High-value customer contribution.
- Geographical spending concentration.
- Customer spending concentration.

### Filtering Behaviour

This page presents overall project findings based on the complete historical analysis period.

It is not dynamically affected by country or year slicers.

### Business Value

Communicates the main analytical findings in a business-oriented format and supports customer engagement, retention, operational planning, geographical expansion assessment, and spending concentration management.

## 8. Report Navigation and Interactivity

Country slicers are synchronized across the six analytical report pages.

Year slicers are available on the Executive Overview, Customer Spending Contribution, and Time Intelligence pages.

The Product Intelligence page also provides product search functionality.

Visual interactions are configured according to the analytical purpose of each page.

The Insights and Recommendations page remains independent of interactive slicers because it communicates overall project findings.

## 9. Analytical Interpretation

All monetary values are presented in British Pounds (GBP).

The Total Sales measure represents gross spending from retained transactions rather than net revenue.

Geographical analysis is based on assigned customer countries.

The report analyzes historical retail transactions and does not provide confirmed churn predictions, profitability analysis, or future sales forecasts.

## 10. Conclusion

The seven report pages provide an integrated view of retail business performance, customer purchasing behaviour, customer segmentation, spending concentration, product performance, and historical spending trends.

The report combines SQL-generated analytical results with dynamic Power BI calculations and interactive visualizations to support business intelligence reporting and informed decision-making.