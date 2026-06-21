-- ==========================================================
-- Customer Lifecycle Analytics Project
-- Customer Analysis SQL
-- PostgreSQL
-- ==========================================================


-- ==========================================================
-- 1. Dataset Overview
-- ==========================================================

-- Total transaksi
SELECT 
    COUNT(*) AS total_transactions
FROM retail_transactions;


-- Total customer
SELECT
    COUNT(DISTINCT customerid) AS total_customers
FROM customer_lifecycle;



-- ==========================================================
-- 2. Revenue Analysis
-- ==========================================================


-- Total Revenue

SELECT
    ROUND(SUM(revenue)::numeric,2) AS total_revenue
FROM retail_transactions;



-- Revenue berdasarkan negara

SELECT
    country,
    ROUND(SUM(revenue)::numeric,2) AS revenue
FROM retail_transactions
GROUP BY country
ORDER BY revenue DESC;



-- Top 10 Country Revenue

SELECT
    country,
    ROUND(SUM(revenue)::numeric,2) AS revenue
FROM retail_transactions
GROUP BY country
ORDER BY revenue DESC
LIMIT 10;



-- Average Order Value

SELECT
    ROUND(
        AVG(order_value)::numeric,
        2
    ) AS average_order_value
FROM
(
    SELECT
        invoiceno,
        SUM(revenue) AS order_value
    FROM retail_transactions
    GROUP BY invoiceno
) x;



-- ==========================================================
-- 3. Top Customer Analysis
-- ==========================================================


-- Top customer berdasarkan revenue

SELECT
    customerid,
    frequency,
    ROUND(monetary::numeric,2) AS total_spending,
    rfm_segment
FROM customer_lifecycle
ORDER BY monetary DESC
LIMIT 10;



-- Customer paling sering transaksi

SELECT
    customerid,
    frequency,
    monetary,
    rfm_segment
FROM customer_lifecycle
ORDER BY frequency DESC
LIMIT 10;



-- ==========================================================
-- 4. RFM Segmentation Analysis
-- ==========================================================


-- Jumlah customer setiap segment

SELECT
    rfm_segment,
    COUNT(*) AS total_customer
FROM customer_lifecycle
GROUP BY rfm_segment
ORDER BY total_customer DESC;



-- Revenue berdasarkan segment

SELECT
    rfm_segment,
    COUNT(*) AS customer,
    ROUND(
        SUM(monetary)::numeric,
        2
    ) AS revenue
FROM customer_lifecycle
GROUP BY rfm_segment
ORDER BY revenue DESC;



-- ==========================================================
-- 5. Customer Value Analysis
-- ==========================================================


SELECT
    customer_value,
    COUNT(*) AS total_customer,
    ROUND(
        SUM(monetary)::numeric,
        2
    ) AS revenue
FROM customer_lifecycle
GROUP BY customer_value
ORDER BY revenue DESC;



-- ==========================================================
-- 6. Churn Analysis
-- ==========================================================


-- Jumlah customer aktif vs churn

SELECT
    customer_status,
    COUNT(*) AS total_customer
FROM customer_lifecycle
GROUP BY customer_status;



-- Churn rate percentage

SELECT
    ROUND(
        SUM(is_churn)::numeric
        /
        COUNT(*) * 100,
        2
    ) AS churn_rate_percentage
FROM customer_lifecycle;



-- ==========================================================
-- 7. Churn Customer Detail
-- ==========================================================


-- Customer yang churn

SELECT
    customerid,
    recency,
    frequency,
    monetary,
    rfm_segment,
    customer_value
FROM customer_lifecycle
WHERE is_churn = 1
ORDER BY monetary DESC;



-- ==========================================================
-- 8. High Value Customer At Risk
-- ==========================================================


SELECT
    customerid,
    monetary,
    frequency,
    recency,
    rfm_segment
FROM customer_lifecycle
WHERE
    is_churn = 1
AND
    customer_value = 'High Value'
ORDER BY monetary DESC;