
USE Olist_Ecommerce_Analytics;


/* =====================================================
   OLIST E-COMMERCE ANALYTICS
   FINAL BUSINESS KPI SUMMARY
   ===================================================== */


-- 1. OVERALL BUSINESS KPIs

SELECT
    (SELECT COUNT(*)
     FROM dbo.olist_orders_dataset) AS total_orders,

    (SELECT COUNT(*)
     FROM dbo.olist_orders_dataset
     WHERE order_status = 'delivered') AS delivered_orders,

    (SELECT COUNT(*)
     FROM dbo.olist_orders_dataset
     WHERE order_status = 'canceled') AS canceled_orders,

    (SELECT COUNT(DISTINCT customer_unique_id)
     FROM dbo.olist_customers_dataset) AS unique_customers,

    (SELECT COUNT(*)
     FROM dbo.olist_products_dataset) AS total_products,

    (SELECT COUNT(*)
     FROM dbo.olist_sellers_dataset) AS total_sellers,

    (SELECT COUNT(*)
     FROM dbo.olist_order_reviews_dataset) AS total_reviews,

    (SELECT CAST(AVG(CAST(review_score AS DECIMAL(10,2)))
                 AS DECIMAL(10,2))
     FROM dbo.olist_order_reviews_dataset) AS avg_review_score;


-- 2. SALES PERFORMANCE KPIs

SELECT
    COUNT(DISTINCT order_id) AS orders_with_items,

    COUNT(*) AS total_order_items,

    CAST(SUM(price) AS DECIMAL(18,2))
        AS product_revenue,

    CAST(SUM(freight_value) AS DECIMAL(18,2))
        AS total_freight,

    CAST(SUM(price + freight_value) AS DECIMAL(18,2))
        AS total_sales_including_freight,

    CAST(
        SUM(price + freight_value) /
        NULLIF(COUNT(DISTINCT order_id), 0)
        AS DECIMAL(18,2)
    ) AS average_order_value

FROM dbo.olist_order_items_dataset;


-- 3. PAYMENT PERFORMANCE KPIs

SELECT
    COUNT(*) AS payment_records,

    COUNT(DISTINCT order_id) AS orders_with_payments,

    CAST(SUM(payment_value) AS DECIMAL(18,2))
        AS total_payment_value,

    CAST(AVG(payment_value) AS DECIMAL(18,2))
        AS average_payment_record_value

FROM dbo.olist_order_payments_dataset;


-- 4. DELIVERY PERFORMANCE KPIs

SELECT
    COUNT(*) AS delivered_orders_with_dates,

    SUM(CASE
            WHEN order_delivered_customer_date
                 <= order_estimated_delivery_date
            THEN 1 ELSE 0
        END) AS on_time_or_early_orders,

    SUM(CASE
            WHEN order_delivered_customer_date
                 > order_estimated_delivery_date
            THEN 1 ELSE 0
        END) AS late_orders,

    CAST(
        AVG(CAST(DATEDIFF(
            DAY,
            order_purchase_timestamp,
            order_delivered_customer_date
        ) AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS average_delivery_days,

    CAST(
        SUM(CASE
                WHEN order_delivered_customer_date
                     > order_estimated_delivery_date
                THEN 1 ELSE 0
            END) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS late_delivery_percentage

FROM dbo.olist_orders_dataset
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_purchase_timestamp IS NOT NULL;


-- 5. CUSTOMER SATISFACTION KPIs

SELECT
    COUNT(*) AS total_reviews,

    CAST(AVG(CAST(review_score AS DECIMAL(10,2)))
         AS DECIMAL(10,2)) AS average_review_score,

    SUM(CASE
            WHEN review_score IN (4, 5)
            THEN 1 ELSE 0
        END) AS positive_reviews,

    SUM(CASE
            WHEN review_score = 3
            THEN 1 ELSE 0
        END) AS neutral_reviews,

    SUM(CASE
            WHEN review_score IN (1, 2)
            THEN 1 ELSE 0
        END) AS negative_reviews,

    CAST(
        SUM(CASE
                WHEN review_score IN (4, 5)
                THEN 1 ELSE 0
            END) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS positive_review_percentage

FROM dbo.olist_order_reviews_dataset;


-- 6. PAYMENT VS ORDER ITEM RECONCILIATION

WITH ItemTotals AS
(
    SELECT
        order_id,
        SUM(price + freight_value) AS item_total
    FROM dbo.olist_order_items_dataset
    GROUP BY order_id
),
PaymentTotals AS
(
    SELECT
        order_id,
        SUM(payment_value) AS payment_total
    FROM dbo.olist_order_payments_dataset
    GROUP BY order_id
),
Reconciliation AS
(
    SELECT
        i.order_id,
        i.item_total,
        p.payment_total,
        p.payment_total - i.item_total AS difference
    FROM ItemTotals i
    INNER JOIN PaymentTotals p
        ON i.order_id = p.order_id
)
SELECT
    COUNT(*) AS matched_orders,

    CAST(SUM(item_total) AS DECIMAL(18,2))
        AS matched_item_total,

    CAST(SUM(payment_total) AS DECIMAL(18,2))
        AS matched_payment_total,

    CAST(SUM(difference) AS DECIMAL(18,2))
        AS net_payment_difference,

    SUM(CASE
            WHEN ABS(difference) > 0.01
            THEN 1 ELSE 0
        END) AS orders_with_difference

FROM Reconciliation;
