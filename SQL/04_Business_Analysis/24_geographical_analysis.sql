
USE Olist_Ecommerce_Analytics;


-- 1. Customer and Order Distribution by State
SELECT
    c.customer_state,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM dbo.olist_customers_dataset c
INNER JOIN dbo.olist_orders_dataset o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC;


-- 2. Total Sales by Customer State
WITH OrderRevenue AS
(
    SELECT
        order_id,
        SUM(price + freight_value) AS order_revenue
    FROM dbo.olist_order_items_dataset
    GROUP BY order_id
)
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    CAST(SUM(r.order_revenue) AS DECIMAL(18,2))
        AS total_sales
FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_customers_dataset c
    ON o.customer_id = c.customer_id
INNER JOIN OrderRevenue r
    ON o.order_id = r.order_id
GROUP BY c.customer_state
ORDER BY total_sales DESC;


-- 3. Average Order Value by Customer State
WITH OrderRevenue AS
(
    SELECT
        order_id,
        SUM(price + freight_value) AS order_revenue
    FROM dbo.olist_order_items_dataset
    GROUP BY order_id
)
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    CAST(AVG(r.order_revenue) AS DECIMAL(18,2))
        AS avg_order_value
FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_customers_dataset c
    ON o.customer_id = c.customer_id
INNER JOIN OrderRevenue r
    ON o.order_id = r.order_id
GROUP BY c.customer_state
ORDER BY avg_order_value DESC;


-- 4. Delivery Performance by Customer State
SELECT
    c.customer_state,
    COUNT(*) AS delivered_orders,
    SUM(CASE
            WHEN o.order_delivered_customer_date
                 <= o.order_estimated_delivery_date
            THEN 1 ELSE 0
        END) AS on_time_orders,
    SUM(CASE
            WHEN o.order_delivered_customer_date
                 > o.order_estimated_delivery_date
            THEN 1 ELSE 0
        END) AS late_orders,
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
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
  AND o.order_purchase_timestamp IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC;


-- 5. Average Review Score by Customer State
SELECT
    c.customer_state,
    COUNT(*) AS total_reviews,
    CAST(AVG(CAST(r.review_score AS DECIMAL(10,2)))
        AS DECIMAL(10,2)) AS avg_review_score
FROM dbo.olist_order_reviews_dataset r
INNER JOIN dbo.olist_orders_dataset o
    ON r.order_id = o.order_id
INNER JOIN dbo.olist_customers_dataset c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY avg_review_score DESC;


-- 6. Top 10 Cities by Order Volume
SELECT TOP 10
    c.customer_city,
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT c.customer_unique_id) AS unique_customers
FROM dbo.olist_customers_dataset c
INNER JOIN dbo.olist_orders_dataset o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_city,
    c.customer_state
ORDER BY total_orders DESC;


-- 7. Seller State-wise Sales Performance
WITH OrderItemSales AS
(
    SELECT
        seller_id,
        order_id,
        price,
        freight_value
    FROM dbo.olist_order_items_dataset
)
SELECT
    s.seller_state,
    COUNT(DISTINCT s.seller_id) AS active_sellers,
    COUNT(DISTINCT i.order_id) AS total_orders,
    COUNT(*) AS total_items,
    CAST(SUM(i.price + i.freight_value) AS DECIMAL(18,2))
        AS total_sales
FROM OrderItemSales i
INNER JOIN dbo.olist_sellers_dataset s
    ON i.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY total_sales DESC;


-- 8. Customer State vs Seller State
SELECT
    c.customer_state,
    s.seller_state,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(*) AS total_items,
    CAST(SUM(i.price + i.freight_value) AS DECIMAL(18,2))
        AS total_sales
FROM dbo.olist_order_items_dataset i
INNER JOIN dbo.olist_orders_dataset o
    ON i.order_id = o.order_id
INNER JOIN dbo.olist_customers_dataset c
    ON o.customer_id = c.customer_id
INNER JOIN dbo.olist_sellers_dataset s
    ON i.seller_id = s.seller_id
GROUP BY
    c.customer_state,
    s.seller_state
ORDER BY total_sales DESC;
