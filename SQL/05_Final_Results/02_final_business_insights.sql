
USE Olist_Ecommerce_Analytics;


/* =====================================================
   OLIST E-COMMERCE ANALYTICS
   FINAL BUSINESS INSIGHTS
   ===================================================== */


-- 1. YEARLY SALES PERFORMANCE

SELECT
    YEAR(o.order_purchase_timestamp) AS sales_year,
    COUNT(DISTINCT o.order_id) AS total_orders,

    CAST(SUM(oi.price) AS DECIMAL(18,2))
        AS product_revenue,

    CAST(SUM(oi.freight_value) AS DECIMAL(18,2))
        AS freight_revenue,

    CAST(SUM(oi.price + oi.freight_value)
         AS DECIMAL(18,2)) AS total_sales

FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_order_items_dataset oi
    ON o.order_id = oi.order_id

WHERE o.order_status <> 'canceled'

GROUP BY YEAR(o.order_purchase_timestamp)
ORDER BY sales_year;

-- 2. CUSTOMER PURCHASE BEHAVIOUR

WITH CustomerOrders AS
(
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM dbo.olist_customers_dataset c
    INNER JOIN dbo.olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)

SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-time'
        ELSE 'Repeat'
    END AS customer_type,

    COUNT(*) AS total_customers,

    CAST(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS customer_percentage

FROM CustomerOrders
GROUP BY
    CASE
        WHEN total_orders = 1 THEN 'One-time'
        ELSE 'Repeat'
    END
ORDER BY total_customers DESC;


-- 3. TOP 10 PRODUCT CATEGORIES BY REVENUE

SELECT TOP 10
    p.product_category_name AS product_category,

    COUNT(*) AS total_items,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    CAST(SUM(oi.price) AS DECIMAL(18,2))
        AS product_revenue,

    CAST(AVG(oi.price) AS DECIMAL(18,2))
        AS average_item_price

FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_products_dataset p
    ON oi.product_id = p.product_id

WHERE p.product_category_name IS NOT NULL

GROUP BY p.product_category_name
ORDER BY product_revenue DESC;


-- 4. PAYMENT METHOD PERFORMANCE

SELECT
    payment_type,

    COUNT(*) AS payment_records,

    COUNT(DISTINCT order_id) AS total_orders,

    CAST(SUM(payment_value) AS DECIMAL(18,2))
        AS total_payment_value,

    CAST(
        SUM(payment_value) * 100.0 /
        SUM(SUM(payment_value)) OVER ()
        AS DECIMAL(10,2)
    ) AS payment_value_percentage

FROM dbo.olist_order_payments_dataset

GROUP BY payment_type
ORDER BY total_payment_value DESC;


-- 5. DELIVERY PERFORMANCE VS CUSTOMER SATISFACTION

SELECT
    CASE
        WHEN o.order_delivered_customer_date
             > o.order_estimated_delivery_date
        THEN 'Late'
        ELSE 'On Time or Early'
    END AS delivery_status,

    COUNT(*) AS total_reviews,

    CAST(
        AVG(CAST(r.review_score AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS average_review_score,

    SUM(CASE
            WHEN r.review_score IN (1,2)
            THEN 1 ELSE 0
        END) AS negative_reviews

FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_order_reviews_dataset r
    ON o.order_id = r.order_id

WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL

GROUP BY
    CASE
        WHEN o.order_delivered_customer_date
             > o.order_estimated_delivery_date
        THEN 'Late'
        ELSE 'On Time or Early'
    END
ORDER BY total_reviews DESC;


-- 6. TOP 10 CUSTOMER STATES BY SALES

SELECT TOP 10
    c.customer_state,

    COUNT(DISTINCT o.order_id) AS total_orders,

    COUNT(*) AS total_items,

    CAST(SUM(oi.price) AS DECIMAL(18,2))
        AS product_revenue,

    CAST(SUM(oi.price + oi.freight_value)
         AS DECIMAL(18,2)) AS total_sales

FROM dbo.olist_customers_dataset c
INNER JOIN dbo.olist_orders_dataset o
    ON c.customer_id = o.customer_id
INNER JOIN dbo.olist_order_items_dataset oi
    ON o.order_id = oi.order_id

GROUP BY c.customer_state
ORDER BY total_sales DESC;
