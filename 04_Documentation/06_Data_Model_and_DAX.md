# Data Model and DAX Calculations

## 1. Data Model Overview

The Retail Business Performance Intelligence project uses a star-schema-based data model developed in Power BI.

The model integrates transactional data, customer information, product information, calendar attributes, customer intelligence, and RFM segmentation results.

The model also includes disconnected helper tables for dynamic customer spending analysis and a dedicated table for organizing DAX measures.

## 2. Data Model Tables

The final Power BI data model contains nine tables.

| Table Name | Table Type | Purpose |
|---|---|---|
| Fact Sales | Fact Table | Stores transaction-level sales information. |
| Dim Customer | Dimension Table | Stores unique customer IDs and assigned countries. |
| Dim Product | Dimension Table | Stores unique stock codes and representative product descriptions. |
| Dim Date | Dimension Table | Supports calendar-based analysis. |
| VW_CUSTOMER_INTELLIGENCE | Customer-Level Table | Stores customer purchasing metrics and classifications. |
| RFM Segmentation | Customer-Level Table | Stores RFM metrics, scores, and customer segments. |
| Dynamic Spending Groups | Disconnected Calculated Table | Supports dynamic spending group calculations. |
| Dynamic Spending Deciles | Disconnected Calculated Table | Supports dynamic spending decile calculations. |
| _Measures | Measure Table | Provides a central location for organizing DAX measures. |

### 2.1 Key Table Fields

The following table describes the primary analytical fields used within the Power BI data model.

| Model Table | Key Fields |
|---|---|
| Fact Sales | INVOICE, INVOICEDATE, CUSTOMER_ID, STOCKCODE, QUANTITY, UNIT_PRICE, SALES_AMOUNT |
| Dim Customer | CUSTOMER_ID, COUNTRY |
| Dim Product | STOCKCODE, DESCRIPTION |
| Dim Date | DATE, YEAR, QUARTER, MONTH_NUMBER, MONTH_NAME, WEEK_NUMBER, DAY, DAY_NAME |
| VW_CUSTOMER_INTELLIGENCE | CUSTOMER_ID, TOTAL_ORDERS, TOTAL_SALES, TOTAL_QUANTITY, AVG_ORDER_VALUE, CUSTOMER_TYPE |
| RFM Segmentation | CUSTOMER_ID, RECENCY, FREQUENCY, MONETARY, RECENCY_SCORE, FREQUENCY_SCORE, MONETARY_SCORE, CUSTOMER_SEGMENT |
| Dynamic Spending Groups | Spending Group |
| Dynamic Spending Deciles | Spending Decile |

The calendar dimension also supports derived reporting attributes used for time-based visualizations.

The _Measures table is dedicated to organizing DAX measures rather than storing analytical records.

## 3. Data Model Record Counts

| Table | Record Count |
|---|---:|
| Fact Sales | 805,549 |
| Dim Customer | 5,878 |
| Dim Product | 4,631 |
| Dim Date | 739 |
| VW_CUSTOMER_INTELLIGENCE | 5,878 |
| RFM Segmentation | 5,878 |
| Dynamic Spending Groups | 5 |
| Dynamic Spending Deciles | 10 |

The _Measures table is used for measure organization rather than analytical data storage.

## 4. Data Model Relationships

The final data model contains five active relationships.

| From Table | To Table | Relationship Column | Cardinality | Filter Direction |
|---|---|---|---|---|
| Dim Customer | Fact Sales | CUSTOMER_ID | One-to-Many | Single |
| Dim Product | Fact Sales | STOCKCODE | One-to-Many | Single |
| Dim Date | Fact Sales | DATE to INVOICEDATE | One-to-Many | Single |
| Dim Customer | VW_CUSTOMER_INTELLIGENCE | CUSTOMER_ID | One-to-One | Both |
| Dim Customer | RFM Segmentation | CUSTOMER_ID | One-to-One | Both |

The dimension tables filter the Fact Sales table through single-direction relationships.

The customer-level tables use one-to-one relationships because each table contains one record per customer.

The Dynamic Spending Groups, Dynamic Spending Deciles, and _Measures tables do not require physical relationships with other tables.

## 5. DAX Measure Organization

A total of 34 DAX measures are organized into six display folders within the _Measures table.

| Display Folder | Number of Measures |
|---|---:|
| Executive KPIs | 5 |
| Customer Intelligence | 6 |
| Customer Segmentation | 8 |
| Customer Spending Contribution | 12 |
| Product Intelligence | 1 |
| Time Intelligence | 2 |
| **Total** | **34** |

## 6. Executive KPIs

These measures provide an overview of retail business performance.

| Measure | Calculation Logic |
|---|---|
| Total Sales | Sum of transaction-level sales amounts. |
| Total Orders | Distinct count of invoice numbers. |
| Total Customers | Distinct count of customer IDs. |
| Total Quantity Sold | Sum of transaction quantities. |
| Average Order Value | Total gross spending divided by total distinct orders. |

### Core DAX Expressions

```dax
Total Sales =
SUM('Fact Sales'[SALES_AMOUNT])
```

```dax
Total Orders =
DISTINCTCOUNT('Fact Sales'[INVOICE])
```

```dax
Total Customers =
DISTINCTCOUNT('Fact Sales'[CUSTOMER_ID])
```

```dax
Total Quantity Sold =
SUM('Fact Sales'[QUANTITY])
```

```dax
Average Order Value =
DIVIDE([Total Sales], [Total Orders], 0)
```

Although the measure is named Total Sales, it represents gross spending from retained transactions rather than net revenue.

## 7. Customer Intelligence Measures

These measures support customer purchasing behaviour and customer-level analysis.

| Measure | Calculation Logic |
|---|---|
| Avg Orders/Customer | Total orders divided by total customers. |
| Avg Qty/Customer | Total quantity sold divided by total customers. |
| One-Time Customers | Count of customers with exactly one distinct invoice. |
| Repeat Customers | Count of customers with more than one distinct invoice. |
| Repeat Customer % | Repeat customers divided by total customers. |
| Customer Type | Returns the selected customer's purchase classification. |

### Representative DAX Expressions

```dax
Avg Orders/Customer =
DIVIDE([Total Orders], [Total Customers])
```

```dax
Avg Qty/Customer =
DIVIDE([Total Quantity Sold], [Total Customers])
```

```dax
Repeat Customer % =
DIVIDE([Repeat Customers], [Total Customers], 0)
```

### Additional Customer Intelligence DAX Expressions

```dax
One-Time Customers =
COUNTROWS(
    FILTER(
        VALUES('Dim Customer'[CUSTOMER_ID]),
        CALCULATE(
            DISTINCTCOUNT('Fact Sales'[INVOICE])
        ) = 1
    )
)
```

```dax
Repeat Customers =
COUNTROWS(
    FILTER(
        VALUES('Dim Customer'[CUSTOMER_ID]),
        CALCULATE(
            DISTINCTCOUNT('Fact Sales'[INVOICE])
        ) > 1
    )
)
```

```dax
Customer Type =
SELECTEDVALUE(
    'VW_CUSTOMER_INTELLIGENCE'[CUSTOMER_TYPE]
)
```

The customer count measures classify customers based on the number of distinct invoices within the applicable filter context. The Customer Type measure returns the existing SQL-generated customer classification.

Customer classifications describe purchasing behaviour within the available historical analysis period.

## 8. Customer Segmentation Measures

The customer segmentation measures support reporting across seven SQL-generated RFM customer segments.

The eight measures include:

- Champions customer count.
- Loyal Customers count.
- Big Spenders count.
- Potential Loyalists count.
- At Risk customer count.
- Lost Customers count.
- Regular Customers count.
- Segment Spending Contribution %.

Customer count measures use CALCULATE and DISTINCTCOUNT to calculate the number of customers belonging to each RFM segment.

### Representative Customer Segment DAX Expression

```dax
Champions =
CALCULATE(
    DISTINCTCOUNT('RFM Segmentation'[CUSTOMER_ID]),
    'RFM Segmentation'[CUSTOMER_SEGMENT] = "Champions"
)
```

The same calculation pattern is applied to the remaining six customer segments using their respective segment labels:

- Loyal Customers
- Big Spenders
- Potential Loyalists
- At Risk
- Lost Customers
- Regular Customers

The Segment Spending Contribution % measure calculates the proportion of monetary spending contributed by each segment within the applicable reporting context.

```dax
Segment Spending Contribution % =
DIVIDE(
    SUM('RFM Segmentation'[MONETARY]),
    CALCULATE(
        SUM('RFM Segmentation'[MONETARY]),
        REMOVEFILTERS('RFM Segmentation'[Segment Display])
    )
)
```

RFM scores and customer segments were generated in Snowflake SQL and imported into Power BI.

Country filtering changes the customers included in the displayed results but does not recalculate their original RFM scores or segment assignments.

## 9. Customer Spending Contribution Measures

Dynamic DAX calculations were implemented to reproduce the customer spending group and decile methodology used in the SQL project.

### 9.1 Disconnected Helper Tables

Two calculated tables were created using GENERATESERIES.

```dax
Dynamic Spending Groups =
GENERATESERIES(1, 5, 1)
```

```dax
Dynamic Spending Deciles =
GENERATESERIES(1, 10, 1)
```

The generated Value columns were renamed Spending Group and Spending Decile respectively.

These tables remain disconnected from the other model tables.

### 9.2 Spending Group Measures

| Measure | Purpose |
|---|---|
| Dynamic Group Customer Count | Calculates the number of customers in each spending group. |
| Dynamic Group Gross Spending | Calculates gross spending within each spending group. |
| Dynamic Group Spending Contribution % | Calculates each group's contribution to total gross spending. |
| Dynamic Group Cumulative Spending % | Calculates cumulative spending contribution across groups. |

### 9.3 Spending Decile Measures

| Measure | Purpose |
|---|---|
| Dynamic Decile Customer Count | Calculates the number of customers in each decile. |
| Dynamic Decile Gross Spending | Calculates gross spending within each decile. |
| Dynamic Decile Spending Contribution % | Calculates each decile's contribution to total gross spending. |
| Dynamic Decile Cumulative Spending % | Calculates cumulative spending contribution across deciles. |

### 9.4 Spending Concentration KPI Measures

| Measure | Purpose |
|---|---|
| Top 20% Customers | Returns the customer count in the highest-spending group. |
| Top 20% Gross Spending | Returns gross spending from the highest-spending group. |
| Top 20% Spending Contribution | Returns the spending contribution of the highest-spending group. |
| Top 10% Spending Contribution | Returns the spending contribution of the highest-spending decile. |

### 9.5 Dynamic Ranking Methodology

The dynamic spending calculations follow these steps:

1. Identify customers within the current filter context.
2. Calculate gross spending for each customer.
3. Retain customers with positive gross spending.
4. Rank customers by gross spending in descending order.
5. Use Customer ID in ascending order to resolve spending ties.
6. Calculate group sizes using QUOTIENT and MOD.
7. Allocate remaining customers to the highest-ranked groups.
8. Identify the customers belonging to each spending group or decile.
9. Calculate customer counts, gross spending, contribution percentages, and cumulative contribution percentages.

This methodology reproduces the customer allocation approach of SQL NTILE(5) and NTILE(10).

### 9.6 Representative Dynamic DAX Calculation

```dax
Dynamic Group Gross Spending =
VAR SelectedGroup =
    SELECTEDVALUE(
        'Dynamic Spending Groups'[Spending Group]
    )

VAR CustomerSpending =
    FILTER(
        ADDCOLUMNS(
            VALUES('Fact Sales'[CUSTOMER_ID]),
            "@Spending", CALCULATE([Total Sales])
        ),
        [@Spending] > 0
    )

VAR CustomerCount =
    COUNTROWS(CustomerSpending)

VAR BaseSize =
    QUOTIENT(CustomerCount, 5)

VAR ExtraCustomers =
    MOD(CustomerCount, 5)

VAR StartPosition =
    (SelectedGroup - 1) * BaseSize
        + MIN(SelectedGroup - 1, ExtraCustomers)

VAR EndPosition =
    SelectedGroup * BaseSize
        + MIN(SelectedGroup, ExtraCustomers)

VAR CustomersToEnd =
    TOPN(
        EndPosition,
        CustomerSpending,
        [@Spending], DESC,
        'Fact Sales'[CUSTOMER_ID], ASC
    )

VAR CustomersBeforeGroup =
    TOPN(
        StartPosition,
        CustomerSpending,
        [@Spending], DESC,
        'Fact Sales'[CUSTOMER_ID], ASC
    )

RETURN
    IF(
        NOT ISBLANK(SelectedGroup),
        SUMX(
            EXCEPT(
                CustomersToEnd,
                CustomersBeforeGroup
            ),
            [@Spending]
        )
    )
```

The spending decile calculation follows the same methodology using ten groups instead of five.

### 9.7 Spending Concentration KPI Expressions

```dax
Top 20% Customers =
CALCULATE(
    [Dynamic Group Customer Count],
    'Dynamic Spending Groups'[Spending Group] = 1
)
```

```dax
Top 20% Gross Spending =
CALCULATE(
    [Dynamic Group Gross Spending],
    'Dynamic Spending Groups'[Spending Group] = 1
)
```

```dax
Top 20% Spending Contribution =
DIVIDE(
    [Top 20% Gross Spending],
    [Total Sales]
)
```

```dax
Top 10% Spending Contribution =
CALCULATE(
    [Dynamic Decile Spending Contribution %],
    'Dynamic Spending Deciles'[Spending Decile] = 1
)
```

Unlike static SQL outputs, these measures dynamically recalculate customer spending rankings based on the selected country and year.

Spending groups represent approximate customer proportions, particularly when the selected population is small.

## 10. Product Intelligence Measure

```dax
Total Products =
DISTINCTCOUNT('Fact Sales'[STOCKCODE])
```

This measure calculates the number of distinct stock codes within the current filter context.

Product-level analysis also uses the existing Total Sales, Total Orders, and Total Quantity Sold measures.

The product count includes non-merchandise stock codes retained in the cleaned dataset.

## 11. Time Intelligence Measures

Two DAX measures support monthly spending comparisons.

### Previous Month Gross Spending

```dax
Previous Month Gross Spending =
CALCULATE(
    [Total Sales],
    PREVIOUSMONTH('Dim Date'[DATE])
)
```

### Month-over-Month Growth

```dax
MoM Growth % =
DIVIDE(
    [Total Sales] - [Previous Month Gross Spending],
    [Previous Month Gross Spending]
)
```

The first available month does not have a previous-month reference within the dataset.

December 2011 is excluded from the monthly growth chart because it contains only partial-month data.

Its recorded spending remains available in the monthly comparison table.

Incomplete calendar quarters are excluded from the quarterly spending chart.

## 12. Filter Context and Slicer Behaviour

### Country Filtering

Country slicers use the COUNTRY column from the Dim Customer table.

Country filtering is synchronized across the six analytical report pages.

The Insights and Recommendations page presents overall project findings and is not dynamically filtered.

### Year Filtering

Year slicers are available on:

- Executive Overview.
- Customer Spending Contribution.
- Time Intelligence.

Customer Intelligence and Customer Segmentation provide customer analysis across the full available historical period.

Product Intelligence supports country filtering and product search functionality.

### Visual Interactions

Visual interactions were configured according to the analytical purpose of each report page.

On the Customer Spending Contribution page, chart and table selections do not change other analytical visuals. This preserves the spending distribution and concentration calculations within the selected country and year context.

## 13. DAX Functions and Concepts Applied

| Function or Concept | Application |
|---|---|
| SUM | Transaction quantity and gross spending aggregation. |
| DISTINCTCOUNT | Unique customers, orders, and stock codes. |
| DIVIDE | Ratios, averages, and percentage calculations. |
| CALCULATE | Filter context modification. |
| FILTER | Conditional table filtering. |
| COUNTROWS | Customer population calculations. |
| VALUES | Customer-level virtual tables. |
| SELECTEDVALUE | Selected group, decile, or customer classification. |
| ADDCOLUMNS | Customer-level spending calculations. |
| GENERATESERIES | Disconnected helper table creation. |
| QUOTIENT | Base customer group size calculation. |
| MOD | Remaining customer allocation. |
| TOPN | Ranked customer selection. |
| EXCEPT | Identification of customers within a ranked group. |
| SUMX | Iteration over customer-level spending. |
| ALL | Cumulative spending calculations across groups and deciles. |
| REMOVEFILTERS | Segment spending contribution calculations. |
| PREVIOUSMONTH | Previous-month spending calculations. |
| IF | Conditional calculation logic. |
| ISBLANK | Handling missing selections. |
| MIN | Allocation of remaining customers. |
| VAR and RETURN | Intermediate calculations and measure readability. |
| Filter Context | Dynamic reporting based on slicer selections. |
| Context Transition | Customer-level aggregation within virtual tables. |

## 14. Numerical Validation

Key DAX results were reconciled against the original SQL reference outputs and reporting-layer data.

| Metric | Reference Result |
|---|---:|
| Total Sales | £17,743,429.18 |
| Total Orders | 36,969 |
| Total Customers | 5,878 |
| Total Quantity Sold | 10,706,167 |
| Average Order Value | £479.95 |
| Total Products | 4,631 |
| Average Orders per Customer | 6.29 |
| One-Time Customers | 1,623 |
| Repeat Customers | 4,255 |
| Repeat Customer Percentage | 72.39% |
| Top 20% Customers | 1,176 |
| Top 20% Gross Spending | £13,708,426.06 |
| Top 20% Spending Contribution | 77.26% |
| Top 10% Spending Contribution | 63.93% |

The validation process also included reviewing relationship cardinalities, measure definitions, customer spending group results, decile results, slicer behaviour, and visual interactions.

Minor rounding differences may occur between customer-level monetary values and transaction-level gross spending calculations.

## 15. Conclusion

The Power BI data model combines relational data modelling, customer-level analytical tables, disconnected calculated tables, and DAX measures to support interactive business intelligence reporting.

The model demonstrates the integration of SQL-based analytical methodologies with dynamic Power BI calculations, enabling business users to explore customer behaviour, spending concentration, product performance, and historical spending trends.