# Project Methodology

The project followed a structured workflow, starting with data preparation and customer behavior analysis in Snowflake SQL and ending with interactive business intelligence reporting in Power BI.

---

## Phase 1 — Data Preparation

The Online Retail II dataset, containing 1,067,371 original transaction records, was imported into Snowflake for analysis.

The data preparation process included:

- Loading the original dataset into Snowflake.
- Profiling the dataset to understand its structure and data quality.
- Identifying missing Customer IDs.
- Identifying canceled invoices and negative quantities.
- Identifying zero and negative prices.
- Identifying exact duplicate transaction records.
- Applying data cleaning rules to exclude records with missing customer IDs, canceled invoices, and invalid prices.
- Creating a cleaned transaction table.
- Performing record count and data quality validation.

A total of 261,822 transaction records were excluded, resulting in 805,549 cleaned transaction records representing 5,878 customers.

Exact duplicate records were retained because there was insufficient evidence to determine whether they represented erroneous records or legitimate repeated transaction lines.

The cleaned dataset provided the foundation for subsequent SQL analysis and Power BI reporting.

---

## Phase 2 — customer behavior analysis

After data preparation, SQL was used to analyze customer purchasing behavior, spending patterns, and customer segmentation.

The analysis included:

1. Customer Purchase Frequency Analysis
2. Customer Frequency Segmentation
3. Customer Spending Analysis
4. Customer Purchase Volume Analysis
5. Customer Recency Analysis
6. RFM Customer Segmentation
7. Top 20% Customer Spending Contribution
8. Customer Decile Spending Analysis
9. RFM Segment Spending Contribution

RFM analysis classified customers into seven segments based on their recency, frequency, and monetary scores.

Customer spending concentration was analyzed using NTILE(5) and NTILE(10) to divide customers into spending groups and deciles.

The analytical results were exported as nine CSV files. The customer-level RFM segmentation output was imported into Power BI, while the spending contribution outputs provided reference results for validating the corresponding dynamic DAX calculations.

---

## Phase 3 — Reporting Layer Development

A reporting layer was developed in Snowflake to provide structured and reusable data sources for Power BI reporting.

### Reporting Views

| Reporting View | Purpose |
|---|---|
| VW_FACT_SALES | Contains transaction-level sales data, invoice numbers, customer IDs, stock codes, transaction dates, quantities, unit prices, and calculated sales amounts. |
| VW_DIM_CUSTOMERS | Contains unique customer IDs and their assigned countries. |
| VW_DIM_PRODUCTS | Contains unique stock codes and their representative product descriptions. |
| VW_DIM_DATE | Contains a continuous calendar with date-related attributes for time-based analysis. |
| VW_CUSTOMER_INTELLIGENCE | Contains customer-level order counts, gross spending, purchase quantities, average order values, and customer classifications. |

### Reporting Layer Methodology

- Gross spending was calculated by multiplying transaction quantity by unit price.
- Each customer was assigned the country associated with their highest number of transaction lines, with alphabetical sorting used to resolve ties.
- Each stock code was assigned its most frequently occurring product description, with alphabetical sorting used to resolve ties.
- The date dimension covers the complete calendar period from 1 December 2009 to 9 December 2011.
- Customers were classified as One-Time Customers or Repeat Customers based on their number of distinct invoices.

The five reporting views were exported as CSV files for use in Power BI.

---

## Phase 4 — Dashboard Development

### 4.1 Data Import and Preparation

The five reporting-layer CSV files and the SQL-generated RFM segmentation CSV file were imported into Power BI.

Power Query was used to prepare the imported data for reporting, including reviewing data types, column names, and table structures.

The final Power BI project uses imported CSV files rather than a live Snowflake connection.

### 4.2 Data Modeling

A star-schema-based data model was developed using the Fact Sales table and its associated dimension tables.

The final data model contains nine tables:

- Fact Sales
- Dim Customer
- Dim Product
- Dim Date
- VW_CUSTOMER_INTELLIGENCE
- RFM Segmentation
- Dynamic Spending Groups
- Dynamic Spending Deciles
- _Measures

One-to-many relationships connect the customer, product, and date dimensions to the Fact Sales table.

One-to-one relationships connect the Dim Customer table to the Customer Intelligence and RFM Segmentation tables.

The Dynamic Spending Groups and Dynamic Spending Deciles tables remain disconnected and support dynamic customer spending calculations.

The _Measures table provides a central location for organizing DAX measures.

### 4.3 DAX Calculations

A total of 34 DAX measures were developed and organized into six display folders:

| Display Folder | Number of Measures |
|---|---:|
| Executive KPIs | 5 |
| Customer Intelligence | 6 |
| Customer Segmentation | 8 |
| Customer Spending Contribution | 12 |
| Product Intelligence | 1 |
| Time Intelligence | 2 |
| **Total** | **34** |

These measures support executive KPI calculations, customer behavior analysis, RFM segment reporting, dynamic spending contribution analysis, product performance, and time-based comparisons.

### 4.4 Dynamic Customer Spending Contribution

Dynamic DAX calculations were developed to reproduce the SQL-based spending group and decile methodology within Power BI.

Customers are ranked by gross spending in descending order, with Customer ID used as a tie-breaker.

The ranked customers are distributed into five spending groups and ten spending deciles.

The calculations include:

- Customer count within each spending group and decile.
- Gross spending within each group and decile.
- Spending contribution percentage.
- Cumulative spending contribution percentage.
- Top 20% customer count.
- Top 20% gross spending.
- Top 20% spending contribution.
- Top 10% spending contribution.

Unlike the original static SQL outputs, the Power BI calculations dynamically recalculate customer rankings based on the selected country and year.

### 4.5 Dashboard Development

Seven report pages were developed:

1. Executive Overview
2. Customer Intelligence
3. Customer Segmentation
4. Customer Spending Contribution
5. Product Intelligence
6. Time Intelligence
7. Insights and Recommendations

Interactive reporting features include:

- Country slicers.
- Year slicers on selected report pages.
- Slicer synchronization.
- Product search functionality.
- Visual-level filtering.
- Interactive charts and tables.
- Customized tooltips.
- Controlled visual interactions.

Customer Intelligence and Customer Segmentation provide lifetime customer analysis within the available dataset period.

The Time Intelligence page includes monthly spending comparisons, month-over-month growth, and quarterly spending analysis.

December 2011 is excluded from the monthly growth chart because the dataset ends on 9 December 2011. However, its recorded spending is retained in the monthly comparison table.

Incomplete calendar quarters are excluded from the quarterly spending chart.

### 4.6 Data Validation and Reconciliation

Power BI calculations and analytical results were compared against the original SQL outputs and reporting-layer data.

The validation process included:

- Reviewing table record counts.
- Checking customer, product, and date relationships.
- Reviewing DAX measure definitions.
- Comparing executive KPIs against SQL reference results.
- Comparing RFM customer counts and spending contribution.
- Comparing spending group and decile results.
- Testing country and year filters.
- Testing visual interactions.
- Reviewing dashboard insights and recommendations.

Key reference results include:

| Metric | Reference Value |
|---|---:|
| Cleaned Transaction Records | 805,549 |
| Total Customers | 5,878 |
| Total Orders | 36,969 |
| Total Products (Distinct Stock Codes) | 4,631 |
| Total Quantity Sold | 10,706,167 |
| Total Gross Spending | £17,743,429.18 |
| Average Order Value | £479.95 |
| Repeat Customer Percentage | 72.39% |
| Top 20% Spending Contribution | 77.26% |
| Top 10% Spending Contribution | 63.93% |

---

## Phase 5 — Business Reporting

The final dashboard combines Snowflake SQL analysis and Power BI reporting to provide a structured view of historical retail business performance.

The dashboard helps users:

- Monitor key business performance indicators.
- Understand customer purchasing behavior.
- Identify repeat and one-time customers.
- Evaluate customer segments and retention opportunities.
- Analyze customer spending concentration.
- Evaluate product performance.
- Understand geographical spending concentration.
- Track monthly and quarterly spending trends.
- Explore business insights through interactive filtering.
- Support business planning and decision-making.

Business insights and recommendations were developed based on the analytical findings, while considering the limitations of the historical dataset and the methodologies used.

All spending figures represent gross spending from retained transactions rather than net revenue after returns and cancellations.

The project demonstrates an end-to-end data analytics workflow, from data preparation and customer analysis in Snowflake SQL to Data Modeling, DAX calculations, interactive visualization, and business intelligence reporting in Power BI.