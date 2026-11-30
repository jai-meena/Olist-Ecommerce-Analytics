
USE Olist_Ecommerce_Analytics;


-- =============================================
-- 1. Order Status Distribution
-- =============================================
SELECT
    order_status,
    COUNT(*) AS total_orders,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS order_percentage
FROM dbo.olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;


-- =============================================
-- 2. Monthly Order Trend
-- =============================================
SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    MONTH(order_purchase_timestamp) AS order_month,
    COUNT(*) AS total_orders
FROM dbo.olist_orders_dataset
WHERE order_purchase_timestamp IS NOT NULL
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp)
ORDER BY order_year, order_month;


-- =============================================
-- 3. Overall Delivery Time Summary
-- DATEDIFF counts calendar-day boundaries
-- =============================================
SELECT
    COUNT(*) AS delivered_orders_with_dates,
    CAST(
        AVG(CAST(DATEDIFF(
            DAY,
            order_purchase_timestamp,
            order_delivered_customer_date
        ) AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS avg_delivery_days,
    MIN(DATEDIFF(
        DAY,
        order_purchase_timestamp,
        order_delivered_customer_date
    )) AS min_delivery_days,
    MAX(DATEDIFF(
        DAY,
        order_purchase_timestamp,
        order_delivered_customer_date
    )) AS max_delivery_days
FROM dbo.olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_purchase_timestamp IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL;


-- =============================================
-- 4. On-Time vs Late Delivery
-- =============================================
SELECT
    CASE
        WHEN order_delivered_customer_date
             <= order_estimated_delivery_date
        THEN 'On Time or Early'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_orders,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS percentage
FROM dbo.olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY
    CASE
        WHEN order_delivered_customer_date
             <= order_estimated_delivery_date
        THEN 'On Time or Early'
        ELSE 'Late'
    END;


-- =============================================
-- 5. Average Delivery Time by Customer State
-- =============================================
SELECT TOP 10
    c.customer_state,
    COUNT(*) AS delivered_orders,
    CAST(
        AVG(CAST(DATEDIFF(
            DAY,
            o.order_purchase_timestamp,
            o.order_delivered_customer_date
        ) AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS avg_delivery_days
FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp IS NOT NULL
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC;


-- =============================================
-- 6. Late Delivery Rate by Customer State
-- =============================================
SELECT
    c.customer_state,
    COUNT(*) AS delivered_orders,
    SUM(CASE
        WHEN o.order_delivered_customer_date
             > o.order_estimated_delivery_date
        THEN 1 ELSE 0
    END) AS late_orders,
    CAST(
        SUM(CASE
            WHEN o.order_delivered_customer_date
                 > o.order_estimated_delivery_date
            THEN 1.0 ELSE 0.0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS late_delivery_percentage
FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_customers_dataset c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY late_delivery_percentage DESC;


-- =============================================
-- 7. Monthly Delivery Performance
-- Grouped by order purchase month
-- =============================================
SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    MONTH(order_purchase_timestamp) AS order_month,
    COUNT(*) AS delivered_orders,
    SUM(CASE
        WHEN order_delivered_customer_date
             > order_estimated_delivery_date
        THEN 1 ELSE 0
    END) AS late_orders,
    CAST(
        SUM(CASE
            WHEN order_delivered_customer_date
                 > order_estimated_delivery_date
            THEN 1.0 ELSE 0.0
        END) * 100.0 / COUNT(*)
        AS DECIMAL(10,2)
    ) AS late_delivery_percentage
FROM dbo.olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_purchase_timestamp IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
GROUP BY
    YEAR(order_purchase_timestamp),
    MONTH(order_purchase_timestamp)
ORDER BY order_year, order_month;


-- =============================================
-- 8. Order Timeline Anomalies
-- =============================================
SELECT
    SUM(CASE
        WHEN order_delivered_carrier_date
             < order_purchase_timestamp
        THEN 1 ELSE 0
    END) AS carrier_before_purchase,

    SUM(CASE
        WHEN order_delivered_customer_date
             < order_delivered_carrier_date
        THEN 1 ELSE 0
    END) AS delivered_before_carrier,

    SUM(CASE
        WHEN order_delivered_customer_date
             < order_purchase_timestamp
        THEN 1 ELSE 0
    END) AS delivered_before_purchase
FROM dbo.olist_orders_dataset;
