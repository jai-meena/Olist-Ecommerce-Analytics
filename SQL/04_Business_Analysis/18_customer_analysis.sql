
USE Olist_Ecommerce_Analytics;

-- 1. Total Customer Records and Unique Customers
SELECT
    COUNT(customer_id) AS total_customer_records,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM dbo.olist_customers_dataset;


-- 2. Customers by State
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM dbo.olist_customers_dataset
GROUP BY customer_state
ORDER BY total_customers DESC;


-- 3. Top 10 Cities by Customers
SELECT TOP 10
    customer_city,
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS total_customers
FROM dbo.olist_customers_dataset
GROUP BY customer_city, customer_state
ORDER BY total_customers DESC;


-- 4. One-Time vs Repeat Customers
WITH customer_orders AS (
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
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,
    COUNT(*) AS total_customers
FROM customer_orders
GROUP BY
    CASE
        WHEN total_orders = 1 THEN 'One-Time Customer'
        ELSE 'Repeat Customer'
    END
ORDER BY total_customers DESC;


-- 5. Orders per Customer Distribution
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM dbo.olist_customers_dataset c
    INNER JOIN dbo.olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT
    total_orders,
    COUNT(*) AS total_customers
FROM customer_orders
GROUP BY total_orders
ORDER BY total_orders;


-- 6. Top 10 Customers by Spending
SELECT TOP 10
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price + oi.freight_value) AS total_spending
FROM dbo.olist_customers_dataset c
INNER JOIN dbo.olist_orders_dataset o
    ON c.customer_id = o.customer_id
INNER JOIN dbo.olist_order_items_dataset oi
    ON o.order_id = oi.order_id
GROUP BY c.customer_unique_id
ORDER BY total_spending DESC;


-- 7. Average Orders per Customer
WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM dbo.olist_customers_dataset c
    INNER JOIN dbo.olist_orders_dataset o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(total_orders) AS total_orders,
    CAST(AVG(CAST(total_orders AS DECIMAL(10,2))) AS DECIMAL(10,2))
        AS avg_orders_per_customer
FROM customer_orders;
