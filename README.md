# Retail Business Performance Intelligence

## Project Overview

Retail Business Performance Intelligence is an end-to-end business intelligence project developed using the Online Retail II dataset to analyze retail business performance, customer purchasing behaviour, customer segmentation, spending concentration, product performance, and historical spending trends.

This project extends the Retail Customer Behavior Analysis project, where retail transaction data was profiled, cleaned, and analyzed using SQL in Snowflake.

The SQL reporting layer and RFM segmentation results were exported as CSV files and imported into Power BI to develop an interactive seven-page dashboard.

The project combines SQL-based data preparation, analytical modelling, DAX calculations, interactive visualizations, and business reporting to support data-driven decision-making.

---

## Dashboard Preview

![Executive Overview](05_Outputs/01_Dashboard_Preview/001_Executive_Overview.png)

[View Complete Dashboard PDF](05_Outputs/03_Dashboard_PDF/Retail_Business_Performance_Intelligence.pdf)

---

## Business Problem

Retail businesses generate large volumes of transactional data. However, raw transaction records alone do not provide sufficient information for understanding business performance and customer purchasing behaviour.

Business users need to understand:

- Overall retail business performance.
- Customer purchasing and repeat purchase behaviour.
- High-value customer segments.
- Customer spending concentration.
- Product performance.
- Geographical spending distribution.
- Monthly and quarterly spending trends.

This project addresses these requirements by transforming retail transaction data into a structured and interactive business intelligence solution.

---

## Project Objectives

- Develop an interactive retail business performance dashboard using Power BI.
- Reuse the SQL reporting layer developed in Snowflake.
- Monitor key business performance indicators.
- Analyze customer purchasing and repeat purchase behaviour.
- Visualize SQL-generated RFM customer segments.
- Analyze customer spending concentration using dynamic spending groups and deciles.
- Evaluate product performance based on gross spending, quantity sold, and order frequency.
- Analyze monthly spending growth and quarterly spending trends.
- Present meaningful business insights and actionable recommendations.

---

## Dataset Overview

| Attribute | Details |
|---|---|
| Dataset | Online Retail II |
| Data Source | UCI Machine Learning Repository |
| Data Type | Retail transaction data |
| Analysis Period | 1 December 2009 to 9 December 2011 |
| Currency | British Pound Sterling (GBP) |
| Original Records | 1,067,371 |
| Excluded Records | 261,822 |
| Cleaned Records | 805,549 |
| Distinct Customers | 5,878 |
| Distinct Stock Codes | 4,631 |

Dataset Source:

https://archive.ics.uci.edu/dataset/502/online+retail+ii

### Data Cleaning Summary

| Removal Category | Records Excluded |
|---|---:|
| Missing Customer IDs | 243,007 |
| Cancelled Invoices after Customer ID Filtering | 18,744 |
| Invalid Prices after Previous Filters | 71 |
| Total Excluded Records | 261,822 |

Duplicate transaction records were retained because there was insufficient evidence to determine whether they represented erroneous duplicates or valid repeated transaction lines.

The cleaned dataset forms the analytical foundation for both the SQL and Power BI projects.

---

## Project Workflow

```text
Online Retail II Dataset
        |
        v
Data Profiling and Cleaning
(Snowflake SQL)
        |
        v
Customer Behaviour Analysis
        |
        v
RFM Segmentation and Spending
Contribution Analysis
        |
        v
SQL Reporting Layer
(Fact and Dimension Views)
        |
        v
Customer Intelligence View
        |
        v
CSV Exports and RFM Results
        |
        v
Power Query and Data Model
        |
        v
DAX Measures
        |
        v
Seven-Page Interactive Dashboard
        |
        v
Business Insights and Recommendations
```

---

## SQL Project Integration

This project extends the Retail Customer Behavior Analysis SQL project.

The SQL project covers data loading, profiling, cleaning, validation, and nine customer analytical outputs:

1. Customer purchase frequency analysis.
2. Customer frequency segmentation.
3. Customer spending analysis.
4. Customer purchase volume analysis.
5. Customer recency analysis.
6. RFM customer segmentation.
7. Top 20% customer spending contribution.
8. Customer decile spending analysis.
9. RFM segment spending contribution.

The SQL reporting layer provides structured datasets for Power BI.

### Reporting Layer

| SQL View | Purpose |
|---|---|
| VW_FACT_SALES | Transaction-level sales and quantity information |
| VW_DIM_CUSTOMERS | Customer identifiers and representative customer countries |
| VW_DIM_PRODUCTS | Stock codes and representative product descriptions |
| VW_DIM_DATE | Continuous calendar and date attributes |
| VW_CUSTOMER_INTELLIGENCE | Customer-level orders, spending, quantity, average order value, and purchase classification |

The five SQL views and RFM segmentation results were exported as CSV files and imported into Power BI.

SQL spending group and decile outputs were used as reference results for validating the dynamic Power BI spending contribution calculations.

Power BI uses imported CSV data rather than a live Snowflake connection.

---

## Power BI Data Model

The project uses a star-schema-based data model extended with customer-level analytical tables and disconnected helper tables.

### Model Tables

| Table | Purpose |
|---|---|
| Fact Sales | Transaction-level analytical data |
| Dim Customer | Customer identifiers and representative countries |
| Dim Product | Stock codes and representative product descriptions |
| Dim Date | Calendar attributes for time-based analysis |
| VW_CUSTOMER_INTELLIGENCE | Customer-level analytical metrics |
| RFM Segmentation | Customer RFM scores and segments |
| Dynamic Spending Groups | Helper table for five spending groups |
| Dynamic Spending Deciles | Helper table for ten spending deciles |
| _Measures | Centralized DAX measure organization |

### Model Characteristics

- Nine model tables.
- Five active relationships.
- Three one-to-many relationships.
- Two one-to-one customer-level relationships.
- Disconnected helper tables for dynamic spending contribution analysis.
- Centralized measure organization.
- Controlled slicer synchronization and visual interactions.

### Model Relationships

| From Table | To Table | Cardinality | Filter Direction |
|---|---|---|---|
| Dim Customer | Fact Sales | One-to-Many | Single |
| Dim Product | Fact Sales | One-to-Many | Single |
| Dim Date | Fact Sales | One-to-Many | Single |
| Dim Customer | VW_CUSTOMER_INTELLIGENCE | One-to-One | Both |
| Dim Customer | RFM Segmentation | One-to-One | Both |

The spending group and decile helper tables remain disconnected from the main data model and are used through DAX calculations.

---

## DAX Measures

The project contains 34 DAX measures organized into six display folders.

| Measure Category | Number of Measures |
|---|---:|
| Executive KPIs | 5 |
| Customer Intelligence | 6 |
| Customer Segmentation | 8 |
| Customer Spending Contribution | 12 |
| Product Intelligence | 1 |
| Time Intelligence | 2 |
| Total | 34 |

DAX calculations support:

- Business performance KPIs.
- Customer purchase classification.
- Customer-level averages.
- RFM segment counts and spending contribution.
- Dynamic customer spending groups and deciles.
- Top 20% and Top 10% spending contribution.
- Cumulative spending contribution.
- Distinct stock code counts.
- Previous-month gross spending.
- Month-over-month spending growth.

Dynamic spending groups and deciles are recalculated according to the selected country and year filters.

---

## Dashboard Pages

The dashboard contains seven report pages.

### 1. Executive Overview

Provides a high-level summary of overall retail business performance.

**Key Metrics**

- Total Sales
- Total Orders
- Total Customers
- Average Order Value
- Total Quantity Sold

**Visualizations**

- Monthly Sales Trend
- Top Products by Sales
- Gross Spending by Customer Country

**Filters:** Country and Year.

[View Executive Overview](05_Outputs/01_Dashboard_Preview/001_Executive_Overview.png)

### 2. Customer Intelligence

Analyzes customer purchasing behaviour and repeat purchase patterns.

**Key Metrics**

- Total Customers
- Repeat Customers
- Repeat Customer %
- One-Time Customers
- Average Orders per Customer
- Average Quantity per Customer

**Visualizations**

- Top 7 Customers by Gross Spending
- Customer purchase classification distribution
- Customer Performance Summary

**Filter:** Country.

Customer classification is based on distinct purchase invoices within the historical analysis period.

Repeat purchase behaviour does not necessarily indicate long-term customer loyalty.

[View Customer Intelligence](05_Outputs/02_Dashboard_Screenshots/02_Customer_Intelligence.png)

### 3. Customer Segmentation

Visualizes customer segments generated through SQL-based RFM analysis.

RFM analysis evaluates customers using three purchasing behaviour metrics:

- Recency: Time since the customer's most recent purchase.
- Frequency: Number of distinct purchase invoices.
- Monetary: Total customer gross spending.

**Customer Segments**

- Champions
- Loyal Customers
- Potential Loyalists
- Big Spenders
- Regular Customers
- At Risk Customers
- Lost Customers

**Visualizations**

- Customer Segment Distribution
- Gross Spending by Customer Segment
- Top 20 Customers by Lifetime Gross Spending

**Filter:** Country.

RFM segments are calculated using the complete historical analysis period. Country filtering displays the existing customer segments without recalculating their RFM scores.

[View Customer Segmentation](05_Outputs/02_Dashboard_Screenshots/03_Customer_Segmentation.png)

### 4. Customer Spending Contribution

Analyzes the concentration of gross spending across ranked customer groups.

**Key Metrics**

- Top 20% Customers
- Top 20% Gross Spending
- Top 20% Spending Contribution
- Top 10% Spending Contribution

**Visualizations**

- Customer Spending Contribution by Decile
- Customer Spending Contribution by Group
- Cumulative Customer Spending Contribution
- Detailed Customer Spending Decile Analysis

**Filters:** Country and Year.

Dynamic DAX calculations reproduce the customer grouping approach used in SQL NTILE analysis while responding to report filters.

Customers are ranked by gross spending in descending order and divided into five spending groups or ten spending deciles.

Customer ID is used as a secondary sorting criterion to ensure consistent ranking when customers have equal spending values.

The analysis highlights individual group contribution, cumulative contribution, and overall customer spending concentration.

[View Customer Spending Contribution](05_Outputs/02_Dashboard_Screenshots/04_Customer_Spending_Contribution.png)

### 5. Product Intelligence

Evaluates product performance using gross spending, quantity sold, and order frequency.

**Key Metrics**

- Total Products
- Gross Spending
- Units Sold
- Orders

**Visualizations**

- Top 20 Products by Gross Spending
- Best Selling Products (Units Sold)
- Most Frequently Ordered Products

**Filters:** Country and Product Search.

Product counts represent distinct stock codes, including retained non-merchandise codes.

[View Product Intelligence](05_Outputs/02_Dashboard_Screenshots/05_Product_Intelligence.png)

### 6. Time Intelligence

Analyzes historical spending patterns and changes across reporting periods.

**Visualizations**

- Monthly Gross Spending Comparison (table).
- Month-over-Month Gross Spending Growth (%) (column chart).
- Quarterly Gross Spending Trend (column chart).
- Data Period Note.

**Filters:** Country and Year.

December 2009 has no previous-month data for growth comparison.

December 2011 is retained in the monthly comparison table but excluded from the MoM growth chart because the dataset ends on 9 December 2011.

The quarterly chart includes only complete quarters.

Positive monthly growth is displayed in dark blue, while negative monthly growth is displayed in red.

[View Time Intelligence](05_Outputs/02_Dashboard_Screenshots/06_Time_Intelligence.png)

### 7. Insights and Recommendations

Summarizes the major analytical findings and provides business recommendations based on the complete historical dataset.

The page covers:

- Year-end spending trends.
- Repeat purchase behaviour.
- High-value customer contribution.
- Geographical spending concentration.
- Customer spending concentration.

This page presents static business findings and is not affected by report slicers.

[View Insights and Recommendations](05_Outputs/02_Dashboard_Screenshots/07_Business_Insights.png)

---

## Business Questions Answered

The dashboard helps answer the following business questions:

- How is the business performing across its key performance indicators?
- Which customers contribute the highest gross spending?
- What proportion of customers made repeat purchases?
- Which customer segments contribute the most gross spending?
- Which customer segments may require retention or re-engagement efforts?
- How concentrated is spending among the highest-spending customers?
- What proportion of gross spending comes from the top 20% and top 10% of customers?
- Which products generate the highest gross spending?
- Which products have the highest quantity sold?
- Which products are ordered most frequently?
- How does spending vary across representative customer countries?
- How does gross spending change across months and complete quarters?

---

## Key Performance Metrics

The following results represent the complete cleaned dataset without report filters.

| Metric | Value |
|---|---:|
| Cleaned Transaction Records | 805,549 |
| Total Gross Spending | £17,743,429.18 |
| Total Orders | 36,969 |
| Total Customers | 5,878 |
| Distinct Stock Codes | 4,631 |
| Total Quantity Sold | 10,706,167 |
| Average Order Value | £479.95 |
| Average Orders per Customer | 6.29 |
| Average Quantity per Customer | 1,821.40 |
| Repeat Customers | 4,255 |
| One-Time Customers | 1,623 |
| Repeat Customer Percentage | 72.39% |
| Top 20% Customers | 1,176 |
| Top 20% Gross Spending | £13,708,426.06 |
| Top 20% Spending Contribution | 77.26% |
| Top 10% Spending Contribution | 63.93% |

---

## Key Business Findings

### 1. Year-End Spending Trends

October and November each recorded over £1 million in gross spending in both 2010 and 2011, indicating stronger spending activity towards the end of these years.

### 2. Repeat Purchase Behaviour

Repeat customers account for 72.39% of the total customer base, showing that most customers made additional purchases during the analysis period.

### 3. High-Value Customer Contribution

Champions represent 21.62% of the customer base and contribute 67.98% of total gross spending.

### 4. Geographical Spending Concentration

Customers assigned to the United Kingdom account for 82.98% of total gross spending, indicating significant geographical concentration.

### 5. Customer Spending Concentration

Approximately 20% of customers contribute 77.26% of total gross spending, while the highest-spending 10% alone contribute 63.93%.

This indicates a high concentration of customer spending.

---

## Business Recommendations

- Plan inventory, staffing, and promotional activities ahead of October and November to prepare for higher customer spending.
- Encourage one-time customers to make repeat purchases through personalized offers and follow-up campaigns.
- Retain Champions and Loyal Customers through loyalty benefits and re-engage At Risk customers through targeted campaigns.
- Explore growth opportunities in EIRE, the Netherlands, Germany, and France while maintaining a strong presence in the UK market.
- Protect spending by retaining high-value customers and increasing spending among other customers to reduce concentration risk.

---

## Dashboard Design and Interactivity

The dashboard follows a consistent visual design across all seven report pages.

Key design considerations include:

- Consistent colour theme and page headers.
- Clear KPI cards and visual titles.
- Appropriate chart selection based on analytical requirements.
- Consistent currency and numerical formatting.
- Selective conditional formatting.
- Meaningful sorting and Top-N filtering.
- Country and year slicer synchronization.
- Controlled visual interactions.
- Clear analytical notes where required.

Conditional formatting includes data bars, background colours, and font colours to improve readability and support meaningful comparisons.

Country filtering is synchronized across the six analytical pages.

Year filtering is available on the Executive Overview, Customer Spending Contribution, and Time Intelligence pages.

The Customer Intelligence and Customer Segmentation pages retain their historical customer-level analytical scope.

---

## Data Validation

The project incorporates validation across SQL analysis, exported datasets, Power BI data modelling, DAX calculations, and dashboard reporting.

Validation activities include:

- Raw and cleaned record count reconciliation.
- Customer, product, and date dimension checks.
- Customer-level metric reconciliation.
- Relationship and filter direction verification.
- DAX measure verification.
- SQL-to-Power BI KPI reconciliation.
- RFM segment count and spending contribution comparison.
- Spending group and decile result comparison.
- Slicer and visual interaction testing.
- Dashboard presentation and output verification.

The reference results are based on the original Snowflake SQL execution. Subsequent validation and sorting improvements are included in the updated SQL scripts but have not been re-executed in Snowflake.

---

## Analytical Limitations

- Gross spending represents the value of retained purchase transactions and should not be interpreted as net revenue or profit.
- Transactions with missing Customer IDs were excluded from the analysis.
- Duplicate transaction lines were retained due to insufficient evidence for removal.
- Each customer is assigned a representative country based on the most frequent country across their retained transaction lines, with alphabetical tie-breaking.
- Product counts represent distinct stock codes, including non-merchandise codes.
- Representative product descriptions are selected using the most frequent description for each stock code, with alphabetical tie-breaking.
- Lost Customers and At Risk Customers are RFM-based classifications, not confirmed churn outcomes.
- RFM scores and segments are calculated using the complete historical analysis period.
- Spending groups and deciles represent approximate customer proportions when the customer population cannot be divided equally, particularly under small filtered populations.
- Incomplete months and quarters are considered when presenting time-based comparisons.
- Minor rounding differences may occur between customer-level and transaction-level aggregations.
- Power BI uses imported CSV data rather than a live Snowflake connection.
- Findings and recommendations are based on historical data and do not represent current retail business performance.

For detailed explanations, refer to the [Analytical Limitations](04_Documentation/07_Analytical_Limitations.md) document.

---

## Technologies Used

### SQL and Data Preparation

- Snowflake
- SQL
- Data Profiling
- Data Cleaning
- Data Validation
- Common Table Expressions
- Window Functions
- RFM Analysis
- Fact and Dimension Views

### Business Intelligence

- Microsoft Power BI Desktop
- Power Query
- DAX
- Star-Schema-Based Data Modelling
- Interactive Dashboarding
- Conditional Formatting
- Slicer Synchronization
- Visual Interaction Management

---

## Repository Structure

```text
Retail_Business_Performance_Intelligence/
|
|-- README.md
|
|-- 01_Dataset/
|   |-- online_retail_II.csv
|   |-- Online_Retail_Cleaned.csv
|
|-- 02_SQL/
|   |-- 01_Reporting_Layer.sql
|   |-- 02_Customer_Intelligence_View.sql
|   |-- 03_RFM_Segmentation.sql
|   |-- 04_SQL_Project_Reference.md
|
|-- 03_PowerBI/
|   |-- Retail Business Performance Intelligence.pbix
|
|-- 04_Documentation/
|   |-- 01_project_overview.md
|   |-- 02_Project_Methodology.md
|   |-- 03_Business_Problem.md
|   |-- 04_Business_Questions.md
|   |-- 05_Project_Outcome.md
|   |-- 06_Data_Model_and_DAX.md
|   |-- 07_Analytical_Limitations.md
|   |-- 08_Report_Pages.md
|   |-- 09_Dashboard_Design.md
|
|-- 05_Outputs/
|   |
|   |-- 01_Dashboard_Preview/
|   |   |-- 001_Executive_Overview.png
|   |
|   |-- 02_Dashboard_Screenshots/
|   |   |-- 02_Customer_Intelligence.png
|   |   |-- 03_Customer_Segmentation.png
|   |   |-- 04_Customer_Spending_Contribution.png
|   |   |-- 05_Product_Intelligence.png
|   |   |-- 06_Time_Intelligence.png
|   |   |-- 07_Business_Insights.png
|   |
|   |-- 03_Dashboard_PDF/
|   |   |-- Retail_Business_Performance_Intelligence.pdf
|   |
|   |-- 04_Power_BI_Exports/
|       |-- RFM_Segmentation.csv
|       |-- VW_CUSTOMER_INTELLIGENCE.csv
|       |-- VW_DIM_CUSTOMERS.csv
|       |-- VW_DIM_DATE.csv
|       |-- VW_DIM_PRODUCTS.csv
|       |-- VW_FACT_SALES.csv
```

---

## Project Documentation

| Document | Description |
|---|---|
| [Project Overview](04_Documentation/01_project_overview.md) | Project introduction, scope, and purpose |
| [Project Methodology](04_Documentation/02_Project_Methodology.md) | End-to-end analytical workflow |
| [Business Problem](04_Documentation/03_Business_Problem.md) | Business requirements and proposed solution |
| [Business Questions](04_Documentation/04_Business_Questions.md) | Analytical questions addressed by the dashboard |
| [Project Outcome](04_Documentation/05_Project_Outcome.md) | Technical and analytical outcomes |
| [Data Model and DAX](04_Documentation/06_Data_Model_and_DAX.md) | Model tables, relationships, and DAX methodology |
| [Analytical Limitations](04_Documentation/07_Analytical_Limitations.md) | Analytical assumptions and interpretation limitations |
| [Report Pages](04_Documentation/08_Report_Pages.md) | Report page objectives, metrics, and visualizations |
| [Dashboard Design](04_Documentation/09_Dashboard_Design.md) | Layout, visual design, formatting, and interactivity |

Additional information about the SQL project integration is available in the [SQL Project Reference](02_SQL/04_SQL_Project_Reference.md) document.

---

## How to View the Project

### Interactive Power BI Dashboard

1. Download the project repository.
2. Install Microsoft Power BI Desktop.
3. Open the PBIX file located in the 03_PowerBI folder.
4. Explore the seven report pages using the available slicers and visual interactions.

The PBIX file contains imported data. A live Snowflake connection is not required to explore the saved report.

If a data refresh is required, update the CSV source paths in Power Query to point to the files inside the 05_Outputs/04_Power_BI_Exports folder.

### Static Dashboard

The dashboard can also be viewed without Power BI Desktop using the exported PDF and individual report page images.

[View Complete Dashboard PDF](05_Outputs/03_Dashboard_PDF/Retail_Business_Performance_Intelligence.pdf)

The PDF provides a static representation of the report. Scrollable tables display the rows visible at the time of export.

---

## Key Features

- End-to-end SQL-to-Power BI analytical workflow.
- Structured SQL reporting layer.
- Star-schema-based analytical data model.
- Seven report pages, including six interactive analytical pages.
- Thirty-four organized DAX measures.
- SQL-based RFM customer segmentation.
- Dynamic customer spending group and decile analysis.
- Customer purchase behaviour analysis.
- Product performance analysis.
- Geographical spending analysis.
- Monthly growth and quarterly spending analysis.
- Selective conditional formatting.
- Business insights and recommendations.
- Supporting technical documentation and analytical limitations.

---

## Business Value

The project transforms retail transaction data into structured and meaningful business information.

The dashboard enables business users to:

- Monitor overall retail business performance.
- Understand customer purchasing behaviour.
- Identify high-value customer segments.
- Evaluate customer spending concentration.
- Compare product performance.
- Understand geographical spending distribution.
- Analyze historical spending trends.
- Identify potential opportunities for customer retention and business planning.

By combining Snowflake SQL and Power BI, the project demonstrates a complete analytical workflow from raw transaction data to business intelligence reporting and actionable recommendations.

---

## Project Outcome

Retail Business Performance Intelligence demonstrates the practical application of SQL, data cleaning, customer behaviour analysis, data modelling, DAX, dashboard development, and business reporting within an integrated retail analytics project.

The final solution provides a structured and interactive approach to understanding historical retail business performance while maintaining transparency about data quality, analytical assumptions, and reporting limitations.