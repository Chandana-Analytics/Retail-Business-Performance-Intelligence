-- ==========================================================
-- Project : Retail Business Performance Intelligence
-- Purpose : RFM Customer Segmentation for Power BI
-- Source  : Retail Customer Behavior Analysis SQL Project
-- ==========================================================

USE DATABASE RETAIL_CUSTOMER_BEHAVIOR_DB;
USE SCHEMA RETAIL_ANALYSIS;

/*====================================================
RFM Customer Value Segmentation Analysis
====================================================*/

-- Calculate customer-level RFM metrics

WITH reference_date AS (
    SELECT MAX(invoicedate) AS latest_purchase_date
    FROM clean_transactions
)
SELECT
    customer_id,
    DATEDIFF(
        DAY,
        MAX(invoicedate),
        (SELECT latest_purchase_date FROM reference_date)
    ) AS recency,
    COUNT(DISTINCT invoice) AS frequency,
    ROUND(SUM(quantity * price), 2) AS monetary
FROM clean_transactions
GROUP BY customer_id;


-- Validate RFM metric ranges

WITH reference_date AS (
    SELECT MAX(invoicedate) AS latest_purchase_date
    FROM clean_transactions
),
rfm_metrics AS (
    SELECT
        customer_id,
        DATEDIFF(
            DAY,
            MAX(invoicedate),
            (SELECT latest_purchase_date FROM reference_date)
        ) AS recency,
        COUNT(DISTINCT invoice) AS frequency,
        ROUND(SUM(quantity * price), 2) AS monetary
    FROM clean_transactions
    GROUP BY customer_id
)
SELECT
    MIN(recency) AS min_recency,
    MAX(recency) AS max_recency,
    MIN(frequency) AS min_frequency,
    MAX(frequency) AS max_frequency,
    MIN(monetary) AS min_monetary,
    MAX(monetary) AS max_monetary
FROM rfm_metrics;


-- Create RFM scores
-- PERCENT_RANK ensures consistent scoring for tied values.
-- Lower recency values receive higher recency scores.

CREATE OR REPLACE TABLE rfm_scores AS
WITH reference_date AS (
    SELECT MAX(invoicedate) AS latest_purchase_date
    FROM clean_transactions
),
rfm_metrics AS (
    SELECT
        customer_id,
        DATEDIFF(
            DAY,
            MAX(invoicedate),
            (SELECT latest_purchase_date FROM reference_date)
        ) AS recency,
        COUNT(DISTINCT invoice) AS frequency,
        ROUND(SUM(quantity * price), 2) AS monetary
    FROM clean_transactions
    GROUP BY customer_id
)
SELECT
    customer_id,
    recency,
    frequency,
    monetary,

    6 - LEAST(
        5,
        1 + FLOOR(5 * PERCENT_RANK() OVER (ORDER BY recency))
    ) AS recency_score,

    LEAST(
        5,
        1 + FLOOR(5 * PERCENT_RANK() OVER (ORDER BY frequency))
    ) AS frequency_score,

    LEAST(
        5,
        1 + FLOOR(5 * PERCENT_RANK() OVER (ORDER BY monetary))
    ) AS monetary_score

FROM rfm_metrics;


-- Validate RFM scores

SELECT
    MIN(recency_score),
    MAX(recency_score),
    MIN(frequency_score),
    MAX(frequency_score),
    MIN(monetary_score),
    MAX(monetary_score)
FROM rfm_scores;


-- Create customer segments based on RFM scores
-- Segment rules are evaluated in priority order.
-- Each customer is assigned to the first matching segment.
-- Lost Customers represent historical inactivity based on
-- RFM scores, not confirmed customer churn.

CREATE OR REPLACE TABLE rfm_segments AS
SELECT
    customer_id,
    recency_score,
    frequency_score,
    monetary_score,
    CASE
        WHEN recency_score >= 4
         AND frequency_score >= 4
         AND monetary_score >= 4
        THEN 'Champions'

        WHEN recency_score >= 3
         AND frequency_score >= 4
        THEN 'Loyal Customers'

        WHEN monetary_score >= 4
         AND frequency_score <= 3
        THEN 'Big Spenders'

        WHEN recency_score >= 4
         AND frequency_score BETWEEN 2 AND 3
        THEN 'Potential Loyalists'

        WHEN recency_score <= 2
         AND frequency_score >= 3
        THEN 'At Risk'

        WHEN recency_score <= 2
         AND frequency_score <= 2
        THEN 'Lost Customers'

        ELSE 'Regular Customers'
    END AS customer_segment
FROM rfm_scores;


-- Analyze customer segment distribution

SELECT
    customer_segment,
    COUNT(*) AS customers
FROM rfm_segments
GROUP BY customer_segment
ORDER BY customers DESC;


-- Final RFM segmentation output
-- Output: 06_RFM_Segmentation_Results.csv
-- This customer-level output is imported into Power BI.

SELECT
    s.customer_id,
    s.recency,
    s.frequency,
    s.monetary,
    s.recency_score,
    s.frequency_score,
    s.monetary_score,
    r.customer_segment
FROM rfm_scores AS s
INNER JOIN rfm_segments AS r
    ON s.customer_id = r.customer_id
ORDER BY s.customer_id;