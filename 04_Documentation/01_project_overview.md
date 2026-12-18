 # Project Overview

**Retail Business Performance Intelligence** is an end-to-end data analytics and business intelligence project built using the **Online Retail II** dataset. It extends the **Retail Customer Behavior Analysis** SQL project by transforming prepared data and analytical findings into an interactive Power BI dashboard.

The project began with data profiling, cleaning, and validation in Snowflake SQL. Records with missing customer IDs, cancelled invoices, and invalid quantities or prices were excluded. From 1,067,371 original transaction records, 805,549 cleaned transaction records representing 5,878 customers were retained for analysis.

SQL was then used to analyze customer purchase frequency, spending, purchase volume, recency, RFM-based customer segmentation, and customer spending contribution.

To support Power BI reporting, a reporting layer was developed in Snowflake using fact and dimension views, along with a Customer Intelligence View. These reporting views and the SQL-generated RFM segmentation results were exported as CSV files and imported into Power BI.

A structured data model, DAX measures, interactive visualizations, and dynamic filtering were implemented in Power BI to analyze business performance across seven report pages:

* Executive Overview
* Customer Intelligence
* Customer Segmentation
* Customer Spending Contribution
* Product Intelligence
* Time Intelligence
* Insights and Recommendations

The dashboard enables users to monitor business performance, understand customer purchasing behaviour, identify high-value customer segments, evaluate spending concentration, assess product and geographical performance, and explore monthly and quarterly spending trends.

This project demonstrates a complete data analytics workflow, combining Snowflake SQL for data preparation and business analysis with Power BI for data modelling, DAX calculations, interactive reporting, and business intelligence.
