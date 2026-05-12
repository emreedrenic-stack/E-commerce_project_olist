
USE Olist_DB;
GO

/* ============================================================
   03 Business Views & Analytical Features

   This script creates additional analytical features and
   business-oriented aggregation tables used for customer
   segmentation, RFM analysis, and executive reporting.

   Key outputs:
   - Customer frequency & scoring metrics
   - High-value / low-rating customer analysis
   - RFM scatter aggregation table
   ============================================================ */


/* ------------------------------------------------------------
   1) Customer Behavioral Features

   Add frequency-based customer metrics used for:
   - RFM segmentation
   - customer value analysis
   - retention analytics
   ------------------------------------------------------------ */

IF COL_LENGTH('dbo.customers', 'frequency') IS NULL
BEGIN
    ALTER TABLE dbo.customers ADD frequency INT NULL;
END
GO

IF COL_LENGTH('dbo.customers', 'f_score') IS NULL
BEGIN
    ALTER TABLE dbo.customers ADD f_score INT NULL;
END
GO


/* ------------------------------------------------------------
   2) Calculate frequency per customer
   ------------------------------------------------------------ */

UPDATE c
SET c.frequency = x.frequency
FROM dbo.customers c
LEFT JOIN (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS frequency
    FROM dbo.orders
    GROUP BY customer_id
) x
    ON c.customer_id = x.customer_id;
GO

UPDATE dbo.customers
SET frequency = 0
WHERE frequency IS NULL;
GO


/* ------------------------------------------------------------
   3) Calculate f_score using quintiles
   ------------------------------------------------------------ */

;WITH frequency_scores AS (
    SELECT
        customer_id,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score
    FROM dbo.customers
)
UPDATE c
SET c.f_score = fs.f_score
FROM dbo.customers c
JOIN frequency_scores fs
    ON c.customer_id = fs.customer_id;
GO


/* ------------------------------------------------------------
   4) High-Value / Low-Satisfaction Customer View

   Create a business-focused table that identifies customers who
   generate high revenue but report low satisfaction scores.

   This view supports:
   - customer retention analysis
   - service recovery prioritization
   - high-value customer experience monitoring
   ------------------------------------------------------------ */

IF OBJECT_ID('dbo.high_value_low_rating', 'U') IS NOT NULL
    DROP TABLE dbo.high_value_low_rating;
GO

;WITH customer_order_summary AS (
    SELECT
        c.customer_id,
        c.customer_city,
        c.customer_state,
        COUNT(DISTINCT o.order_id) AS total_orders,
        CAST(SUM(COALESCE(oi.price, 0) + COALESCE(oi.freight_value, 0)) AS DECIMAL(18,2)) AS total_spent,
        CAST(AVG(CAST(orv.review_score AS FLOAT)) AS INT) AS review_score,
        MAX(o.order_purchase_timestamp) AS last_order_date
    FROM dbo.customers c
    JOIN dbo.orders o
        ON c.customer_id = o.customer_id
    JOIN dbo.order_items oi
        ON o.order_id = oi.order_id
    LEFT JOIN dbo.order_reviews orv
        ON o.order_id = orv.order_id
    GROUP BY
        c.customer_id,
        c.customer_city,
        c.customer_state
),
ranked_customers AS (
    SELECT
        *,
        NTILE(100) OVER (ORDER BY total_spent ASC) AS spending_percentile
    FROM customer_order_summary
    WHERE total_spent IS NOT NULL
)
SELECT
    customer_id,
    customer_city,
    customer_state,
    total_orders,
    total_spent,
    review_score,
    last_order_date,
    spending_percentile
INTO dbo.high_value_low_rating
FROM ranked_customers
WHERE spending_percentile >= 80
  AND review_score <= 3;
GO


/* ------------------------------------------------------------
   5) RFM Segment Distribution Table

   Create an aggregated table for visualizing customer segments
   across recency and monetary value buckets.

   This table supports:
   - RFM segment comparison
   - customer value distribution analysis
   - scatter/bubble chart reporting in Power BI
   ------------------------------------------------------------ */

IF OBJECT_ID('dbo.rfm_scatter_table', 'U') IS NOT NULL
    DROP TABLE dbo.rfm_scatter_table;
GO

SELECT
    CAST(ROUND(CAST(recency_days AS FLOAT) / 30.0, 0) AS DECIMAL(20,6)) AS recency_bucket,
    CAST(ROUND(CAST(monetary AS FLOAT) / 100.0, 0) AS DECIMAL(22,8)) AS monetary_bucket,
    rfm_segment,
    COUNT(*) AS customer_count,
    CAST(AVG(CAST(recency_days AS FLOAT)) AS DECIMAL(38,6)) AS avg_recency_days,
    CAST(AVG(CAST(monetary AS FLOAT)) AS DECIMAL(38,6)) AS avg_monetary
INTO dbo.rfm_scatter_table
FROM dbo.customers
WHERE recency_days IS NOT NULL
  AND monetary IS NOT NULL
  AND rfm_segment IS NOT NULL
GROUP BY
    CAST(ROUND(CAST(recency_days AS FLOAT) / 30.0, 0) AS DECIMAL(20,6)),
    CAST(ROUND(CAST(monetary AS FLOAT) / 100.0, 0) AS DECIMAL(22,8)),
    rfm_segment;
GO


/* ------------------------------------------------------------
   6) Optional indexes for Power BI performance
   ------------------------------------------------------------ */

CREATE INDEX IX_high_value_low_rating_last_order_date
ON dbo.high_value_low_rating(last_order_date);
GO

CREATE INDEX IX_rfm_scatter_table_segment
ON dbo.rfm_scatter_table(rfm_segment);
GO


/* ------------------------------------------------------------
   7) Quick validation
   ------------------------------------------------------------ */

SELECT COUNT(*) AS high_value_low_rating_rows
FROM dbo.high_value_low_rating;

SELECT COUNT(*) AS rfm_scatter_table_rows
FROM dbo.rfm_scatter_table;

SELECT TOP 5
    customer_id,
    frequency,
    f_score,
    recency_days,
    monetary,
    r_score,
    m_score,
    rfm_segment
FROM dbo.customers;
GO
