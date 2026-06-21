-- ==========================================================
-- Customer Lifecycle Analytics
-- Business Dashboard SQL
-- ==========================================================



-- ==========================================================
-- 1. Executive KPI Overview
-- ==========================================================


SELECT

    COUNT(DISTINCT customerid)
        AS total_customer,

    COUNT(DISTINCT invoiceno)
        AS total_orders,

    ROUND(
        SUM(revenue)::numeric,
        2
    )
        AS total_revenue,

    ROUND(
        AVG(revenue)::numeric,
        2
    )
        AS avg_transaction_value

FROM retail_transactions;



-- ==========================================================
-- 2. Monthly Revenue Trend
-- ==========================================================


SELECT

    DATE_TRUNC(
        'month',
        invoicedate
    ) AS month,

    ROUND(
        SUM(revenue)::numeric,
        2
    ) AS revenue

FROM retail_transactions

GROUP BY month
ORDER BY month;



-- ==========================================================
-- 3. Monthly Active Customer
-- ==========================================================


SELECT

    DATE_TRUNC(
        'month',
        invoicedate
    ) AS month,

    COUNT(
        DISTINCT customerid
    ) AS active_customer


FROM retail_transactions

GROUP BY month
ORDER BY month;



-- ==========================================================
-- 4. Country Performance
-- ==========================================================


SELECT

    country,

    COUNT(
        DISTINCT customerid
    ) AS customers,


    ROUND(
        SUM(revenue)::numeric,
        2
    ) AS revenue


FROM retail_transactions

GROUP BY country

ORDER BY revenue DESC

LIMIT 10;



-- ==========================================================
-- 5. Customer Segment Dashboard
-- ==========================================================


SELECT

    rfm_segment,

    COUNT(*) AS customers,

    ROUND(
        SUM(monetary)::numeric,
        2
    ) AS revenue


FROM customer_lifecycle

GROUP BY rfm_segment

ORDER BY revenue DESC;



-- ==========================================================
-- 6. Customer Status Dashboard
-- ==========================================================


SELECT

    customer_status,

    COUNT(*) AS customers,

    ROUND(
        SUM(monetary)::numeric,
        2
    ) AS revenue


FROM customer_lifecycle

GROUP BY customer_status;



-- ==========================================================
-- 7. Customer Value Dashboard
-- ==========================================================


SELECT

    customer_value,

    COUNT(*) AS customers,

    ROUND(
        AVG(monetary)::numeric,
        2
    ) AS avg_customer_value


FROM customer_lifecycle

GROUP BY customer_value

ORDER BY avg_customer_value DESC;