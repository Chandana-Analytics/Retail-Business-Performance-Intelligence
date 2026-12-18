# SQL Project Reference

## 1. Original SQL Project

The Retail Business Performance Intelligence project extends the **Retail Customer Behavior Analysis** SQL project developed using Snowflake.

The original SQL project focused on understanding retail customer purchasing behaviour through structured data preparation and analytical SQL queries.

### Data Preparation

- Data Loading
- Data Profiling
- Data Cleaning
- Data Quality Validation

### Customer Behaviour Analysis

The SQL project generated nine analytical outputs:

1. Customer Purchase Frequency Analysis
2. Customer Frequency Segmentation Analysis
3. Customer Spending Analysis
4. Customer Purchase Volume Analysis
5. Customer Recency Analysis
6. RFM Customer Segmentation
7. Customer Spending Contribution Analysis – Top 20% Customers
8. Customer Spending Contribution Analysis – Customer Deciles
9. Customer Spending Contribution Analysis – RFM Segments

The original SQL project serves as the analytical foundation for the Power BI reporting solution.

## 2. Snowflake Reporting Layer

During the Power BI phase, five additional reporting views were created in Snowflake to support structured dashboard reporting.

| Reporting View | Purpose |
|---|---|
| VW_FACT_SALES | Provides transaction-level sales data. |
| VW_DIM_CUSTOMERS | Provides unique customer IDs and assigned countries. |
| VW_DIM_PRODUCTS | Provides unique stock codes and representative product descriptions. |
| VW_DIM_DATE | Provides calendar attributes for time-based analysis. |
| VW_CUSTOMER_INTELLIGENCE | Provides customer-level purchasing metrics and classifications. |

These views provide the foundation for the Power BI data model.

## 3. SQL Scripts Included in This Project

| SQL Script | Purpose |
|---|---|
| 01_Reporting_Layer.sql | Creates the fact sales and three dimension views. |
| 02_Customer_Intelligence_View.sql | Creates the customer intelligence reporting view. |
| 03_RFM_Segmentation.sql | Documents the RFM scoring, customer segmentation, and customer-level export methodology used in the original SQL project. |

The complete data loading, profiling, cleaning, and customer behaviour analysis scripts are maintained in the original Retail Customer Behavior Analysis project.

## 4. SQL-to-Power BI Integration

The five Snowflake reporting views were exported as CSV files and imported into Power BI.

The customer-level RFM segmentation results generated during the original SQL project were also exported as a CSV file and imported into Power BI.

The final Power BI dashboard uses these six CSV files as its analytical data sources rather than maintaining a live connection to Snowflake.

The exported CSV files are maintained in the Power BI exports subfolder within the 05_Outputs directory.

## 5. Dynamic Customer Spending Analysis

The original SQL project used NTILE(5) and NTILE(10) to analyze customer spending groups and deciles.

In Power BI, equivalent customer allocation logic was implemented using dynamic DAX calculations.

This enables customer spending rankings, group allocations, decile allocations, and contribution percentages to be recalculated based on selected customer countries and years.

The original SQL spending contribution outputs serve as reference results for numerical reconciliation.

RFM scores and segment assignments remain based on the original SQL-generated customer classifications.

## 6. Relationship Between Both Projects

| Retail Customer Behavior Analysis | Retail Business Performance Intelligence |
|---|---|
| Data loading and profiling | Reporting-layer integration |
| Data cleaning and validation | Power Query and data modelling |
| SQL customer behaviour analysis | Interactive customer intelligence reporting |
| RFM scoring and segmentation | Customer segmentation visualization |
| Spending contribution analysis | Dynamic DAX spending concentration analysis |
| SQL analytical outputs | Interactive dashboards and business reporting |

Both projects form a connected end-to-end data analytics workflow.

The SQL project focuses on data preparation and analytical logic, while the Power BI project extends those results through data modelling, DAX calculations, interactive visualizations, business insights, and recommendations.

## 7. Conclusion

The Retail Business Performance Intelligence project builds upon the analytical foundation established in the Retail Customer Behavior Analysis project.

Together, these projects demonstrate the integration of Snowflake SQL and Power BI to transform historical retail transaction data into structured analytical results and interactive business intelligence reporting.