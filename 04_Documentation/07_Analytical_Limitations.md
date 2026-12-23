# Analytical Limitations

## 1. Introduction

The Retail Business Performance Intelligence project analyzes historical retail transaction data using Snowflake SQL and Power BI.

Although the project provides meaningful insights into customer behavior, spending concentration, product performance, and business trends, certain data and methodological limitations must be considered when interpreting the results.

This document explains the identified limitations, their analytical impact, and the appropriate interpretation of the findings.

---

## 2. Data and Analytical Limitations

### 2.1 Gross Spending Rather Than Net Revenue

**Limitation:**

Canceled invoices were excluded during data cleaning, removing the associated return-related transaction lines. Original positive purchase transactions were retained even when corresponding cancellation transactions were excluded.

**Analytical Impact:**

The calculated spending figures do not account for the complete financial impact of returns, refunds, and cancellations. Therefore, they may exceed the actual net revenue received by the business.

**Correct Interpretation:**

The reported £17,743,429.18 represents gross spending from retained transactions rather than net revenue.

The Power BI measure named Total Sales should be interpreted accordingly.

---

### 2.2 Exclusion of Missing Customer IDs

**Limitation:**

A total of 243,007 original transaction records containing missing Customer IDs were excluded during data cleaning.

**Analytical Impact:**

Transactions without identifiable customers are not represented in the final customer behavior analysis or dashboard KPIs.

The cleaned dataset therefore does not represent every transaction recorded in the original dataset.

**Correct Interpretation:**

All customer-level findings and business performance metrics apply to the retained transactions associated with identifiable customers.

---

### 2.3 Retention of Exact Duplicate Records

**Limitation:**

Exact duplicate transaction records were identified during data profiling but were retained in the cleaned dataset.

There was insufficient evidence to determine whether these records represented erroneous duplicates or legitimate repeated transaction lines.

**Analytical Impact:**

If some retained duplicate records represent data entry errors, calculated quantities and gross spending may be overstated.

Removing all duplicate records without supporting evidence could also result in the loss of legitimate transactions.

**Correct Interpretation:**

The analysis preserves the retained transaction records without making unsupported assumptions about duplicate validity.

---

### 2.4 Customer Country Assignment

**Limitation:**

Some customers have transactions associated with more than one country.

To maintain one record per customer in the customer dimension, each customer was assigned the country associated with their highest number of retained transaction lines.

Alphabetical sorting was used to resolve ties.

**Analytical Impact:**

All retained transactions belonging to a customer are associated with that customer's assigned country in Power BI.

Consequently, country-level spending totals may differ from results calculated directly using the original transaction-level country information.

**Correct Interpretation:**

Geographical analysis represents spending by assigned customer country rather than the original country associated with every individual transaction.

The country slicer and geographical findings should be interpreted using this methodology.

---

### 2.5 Non-Merchandise Stock Codes

**Limitation:**

The dataset contains stock codes representing non-merchandise entries, including postage, manual entries, and carriage-related charges.

These stock codes were retained in the cleaned dataset.

**Analytical Impact:**

The Total Products measure includes both merchandise and non-merchandise stock codes.

Product-level spending rankings may also include non-merchandise entries.

**Correct Interpretation:**

The reported 4,631 products represent distinct stock codes rather than exclusively physical merchandise products.

Product performance findings should be interpreted within this definition.

---

### 2.6 Representative Product Descriptions

**Limitation:**

Some stock codes are associated with multiple product descriptions in the original transaction data.

To maintain one record per stock code in the product dimension, the most frequently occurring description was selected.

Alphabetical sorting was used to resolve ties.

**Analytical Impact:**

The product description displayed in Power BI may differ from the description recorded in an individual transaction.

**Correct Interpretation:**

Product descriptions represent standardized reporting labels.

Product-level calculations are based on stock codes rather than product descriptions alone.

---

### 2.7 RFM Segmentation Does Not Establish Confirmed Churn

**Limitation:**

RFM segmentation classifies customers using recency, frequency, and monetary spending within the available historical dataset.

The dataset does not contain confirmed customer churn labels or information about customer activity after the analysis period.

**Analytical Impact:**

Customers classified as Lost Customers or At Risk cannot be confirmed as permanently inactive or churned.

Similarly, repeat purchase behavior does not establish current customer loyalty.

**Correct Interpretation:**

RFM segments represent historical purchasing behavior and relative customer characteristics.

Lost Customers and At Risk customers represent potential re-engagement opportunities rather than confirmed customer churn.

---

### 2.8 Static RFM Scores and Segment Assignments

**Limitation:**

RFM scores and customer segment assignments were calculated in Snowflake using the complete cleaned dataset and imported into Power BI.

These scores are not dynamically recalculated when report filters are applied.

**Analytical Impact:**

Selecting a country changes the customers included in the displayed segment results but does not change their original RFM scores or segment assignments.

The segmentation therefore does not represent a newly calculated RFM model for each selected country.

**Correct Interpretation:**

Customer Segmentation provides a filtered view of the original dataset-wide RFM classifications.

This differs from the Customer Spending Contribution page, where customer spending rankings are dynamically recalculated based on the selected country and year.

---

### 2.9 Approximate Customer Spending Groups and Deciles

**Limitation:**

Customer spending concentration is analyzed using five spending groups and ten spending deciles.

Customers are distributed into groups as evenly as possible, with remaining customers allocated to the highest-ranked groups.

Customer counts cannot always be divided equally into five or ten groups.

**Analytical Impact:**

The highest-spending group may contain slightly more than 20% of customers, while the highest-spending decile may contain slightly more than 10%.

This difference becomes more significant when country and year filters produce small customer populations.

For example, when a selected country contains only two customers, the highest-spending group and decile may each contain one customer, representing 50% of the selected customer population.

**Correct Interpretation:**

Top 20% and Top 10% spending contribution measures represent the highest-spending group and decile respectively.

These percentages describe approximate customer population proportions rather than exact proportions under every filter selection.

---

### 2.10 Incomplete Time Periods

**Limitation:**

The dataset covers the period from 1 December 2009 to 9 December 2011.

The first and final calendar years are incomplete, and December 2011 contains only partial-month data.

**Analytical Impact:**

Comparing December 2011 with a complete previous month could create a misleading impression of declining spending.

Comparing incomplete quarters or calendar years with complete periods could also produce misleading growth conclusions.

**Handling in Power BI:**

- December 2009 has no previous-month reference within the dataset.
- December 2011 is excluded from the month-over-month growth chart.
- December 2011 remains included in the monthly comparison table to preserve its recorded spending.
- The incomplete fourth quarters of 2009 and 2011 are excluded from the quarterly spending chart.
- Year-over-year growth is not presented because the available calendar years do not provide comparable complete annual periods.

**Correct Interpretation:**

Time-based findings should be interpreted according to the available data coverage and the completeness of the periods being compared.

Observed spending patterns do not establish long-term seasonal trends beyond the available historical period.

---

### 2.11 Monetary and Percentage Rounding

**Limitation:**

Some SQL customer-level analytical outputs contain monetary values rounded to two decimal places.

Power BI transaction-level calculations aggregate the underlying sales amounts before displaying rounded results.

**Analytical Impact:**

Minor differences may occur between the sum of individually rounded customer-level monetary values and the rounded transaction-level gross spending total.

For example:

- Transaction-level gross spending: £17,743,429.18
- Sum of rounded customer-level monetary values: £17,743,429.16
- Difference: £0.02

Individually rounded contribution percentages may also sum to 99.99% or 100.01% instead of exactly 100%.

**Correct Interpretation:**

These minor differences result from rounding at different aggregation levels.

Overall gross spending KPIs use transaction-level calculations, while customer-level RFM reporting uses the imported customer-level monetary values.

---

### 2.12 CSV-Based Data Connectivity

**Limitation:**

The final Power BI project uses imported CSV files exported from the Snowflake reporting views and SQL-generated RFM segmentation results.

It does not maintain a live connection to Snowflake.

**Analytical Impact:**

Changes made to the Snowflake source data or reporting views are not automatically reflected in Power BI.

Updated source data would require new CSV exports and a Power BI data refresh.

**Correct Interpretation:**

The dashboard represents the exported historical dataset rather than a continuously updated business reporting system.

The project demonstrates SQL-to-Power BI integration through a file-based reporting workflow.

---

### 2.13 Historical Dataset and Business Recommendations

**Limitation:**

The Online Retail II dataset contains historical transactions from December 2009 to December 2011.

The dataset does not provide current business information, profit margins, operating costs, marketing campaign outcomes, or confirmed customer activity after the analysis period.

**Analytical Impact:**

The project cannot establish current business performance, profitability, confirmed customer churn, or the future effectiveness of proposed business strategies.

Historical purchasing patterns may not reflect present market conditions.

**Correct Interpretation:**

Business insights describe observed historical performance.

Recommendations concerning customer retention, re-engagement, geographical expansion, inventory planning, and spending diversification represent potential business opportunities rather than guaranteed future outcomes.

---

## 3. Summary of Analytical Limitations

| ID | Limitation | Interpretation |
|---|---|---|
| L01 | Gross spending rather than net revenue | Spending excludes the financial impact of removed cancellations and returns. |
| L02 | Missing Customer IDs | Findings apply to retained identifiable customer transactions. |
| L03 | Retained duplicate records | Potential duplicate-related overstatement cannot be ruled out. |
| L04 | Customer country assignment | Geography represents assigned customer countries. |
| L05 | Non-merchandise stock codes | Product counts represent distinct stock codes. |
| L06 | Representative product descriptions | Descriptions are standardized reporting labels. |
| L07 | RFM and churn interpretation | Customer segments do not establish confirmed churn. |
| L08 | Static RFM segmentation | Country filtering does not recalculate RFM scores. |
| L09 | Approximate spending groups | Top 20% and Top 10% represent approximate customer proportions. |
| L10 | Incomplete time periods | Growth comparisons require appropriate period coverage. |
| L11 | Rounding differences | Minor differences may arise from different aggregation levels. |
| L12 | CSV-based connectivity | The dashboard represents exported data rather than a live source. |
| L13 | Historical dataset | Findings and recommendations do not establish current or future business outcomes. |

---

## 4. Conclusion

The identified limitations define the scope and appropriate interpretation of the Retail Business Performance Intelligence project.

By documenting data quality considerations, analytical assumptions, calculation boundaries, and reporting limitations, the project provides transparency regarding how its findings were generated and how they should be used.

The final dashboard supports historical business performance analysis, customer behavior analysis, spending concentration assessment, product analysis, and informed business planning within the boundaries of the available dataset.