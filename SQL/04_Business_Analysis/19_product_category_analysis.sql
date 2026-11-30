
USE Olist_Ecommerce_Analytics;

-- 1. Total Products and Product Categories
SELECT
    COUNT(*) AS total_products,
    COUNT(DISTINCT product_category_name) AS distinct_categories,
    COUNT(DISTINCT CASE
        WHEN product_category_name IS NULL THEN NULL
        ELSE product_category_name
    END) AS non_null_categories
FROM dbo.olist_products_dataset;


-- 2. Products by Category
SELECT
    COALESCE(product_category_name, 'Unknown') AS product_category,
    COUNT(*) AS total_products
FROM dbo.olist_products_dataset
GROUP BY product_category_name
ORDER BY total_products DESC;


-- 3. Total Quantity Sold by Category
SELECT
    COALESCE(p.product_category_name, 'Unknown') AS product_category,
    COUNT(*) AS total_items_sold
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_items_sold DESC;


-- 4. Revenue by Product Category
SELECT
    COALESCE(p.product_category_name, 'Unknown') AS product_category,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    SUM(oi.price) AS product_revenue,
    SUM(oi.freight_value) AS freight_revenue,
    SUM(oi.price + oi.freight_value) AS total_revenue
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC;


-- 5. Top 10 Products by Quantity Sold
SELECT TOP 10
    p.product_id,
    COALESCE(p.product_category_name, 'Unknown') AS product_category,
    COUNT(*) AS total_items_sold,
    SUM(oi.price) AS product_revenue
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY total_items_sold DESC;


-- 6. Top 10 Products by Product Revenue
SELECT TOP 10
    p.product_id,
    COALESCE(p.product_category_name, 'Unknown') AS product_category,
    COUNT(*) AS total_items_sold,
    SUM(oi.price) AS product_revenue
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY product_revenue DESC;


-- 7. Average Product Price by Category
SELECT
    COALESCE(p.product_category_name, 'Unknown') AS product_category,
    COUNT(*) AS total_items_sold,
    CAST(AVG(oi.price) AS DECIMAL(10,2)) AS avg_product_price
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY avg_product_price DESC;


-- 8. Highest Priced Products
SELECT TOP 10
    p.product_id,
    COALESCE(p.product_category_name, 'Unknown') AS product_category,
    MAX(oi.price) AS highest_selling_price
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_products_dataset p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY highest_selling_price DESC;
