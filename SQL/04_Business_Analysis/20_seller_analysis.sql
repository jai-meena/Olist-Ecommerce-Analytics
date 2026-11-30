
USE Olist_Ecommerce_Analytics;


-- =============================================
-- 1. Total Sellers and Seller Locations
-- =============================================
SELECT
    COUNT(*) AS total_sellers,
    COUNT(DISTINCT seller_state) AS total_states,
    COUNT(DISTINCT seller_city) AS total_cities
FROM dbo.olist_sellers_dataset;


-- =============================================
-- 2. Sellers by State
-- =============================================
SELECT
    seller_state,
    COUNT(*) AS total_sellers
FROM dbo.olist_sellers_dataset
GROUP BY seller_state
ORDER BY total_sellers DESC;


-- =============================================
-- 3. Top 10 Cities by Seller Count
-- =============================================
SELECT TOP 10
    seller_city,
    seller_state,
    COUNT(*) AS total_sellers
FROM dbo.olist_sellers_dataset
GROUP BY seller_city, seller_state
ORDER BY total_sellers DESC;


-- =============================================
-- 4. Total Orders and Items per Seller
-- =============================================
SELECT
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items,
    COUNT(DISTINCT oi.seller_id) AS active_sellers
FROM dbo.olist_order_items_dataset oi;


-- =============================================
-- 5. Top 10 Sellers by Order Volume
-- =============================================
SELECT TOP 10
    s.seller_id,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_state
ORDER BY total_orders DESC, total_items_sold DESC;


-- =============================================
-- 6. Top 10 Sellers by Product Revenue
-- =============================================
SELECT TOP 10
    s.seller_id,
    s.seller_state,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    SUM(oi.price) AS product_revenue,
    SUM(oi.freight_value) AS freight_value,
    SUM(oi.price + oi.freight_value) AS total_revenue
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_state
ORDER BY product_revenue DESC;


-- =============================================
-- 7. Average Order Value per Seller
-- =============================================
WITH SellerOrderRevenue AS
(
    SELECT
        seller_id,
        order_id,
        SUM(price + freight_value) AS order_revenue
    FROM dbo.olist_order_items_dataset
    GROUP BY seller_id, order_id
)
SELECT
    seller_id,
    COUNT(*) AS total_orders,
    SUM(order_revenue) AS total_revenue,
    CAST(AVG(order_revenue) AS DECIMAL(12,2)) AS avg_order_value
FROM SellerOrderRevenue
GROUP BY seller_id
ORDER BY avg_order_value DESC;


-- =============================================
-- 8. Sellers with No Sales
-- =============================================
SELECT
    COUNT(*) AS sellers_without_sales
FROM dbo.olist_sellers_dataset s
LEFT JOIN dbo.olist_order_items_dataset oi
    ON s.seller_id = oi.seller_id
WHERE oi.seller_id IS NULL;
