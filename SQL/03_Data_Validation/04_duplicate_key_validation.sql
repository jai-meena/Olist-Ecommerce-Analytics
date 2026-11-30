USE Olist_Ecommerce_Analytics;


-- 1. Customers
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT customer_id) AS Unique_IDs,
    COUNT(*) - COUNT(DISTINCT customer_id) AS Duplicates
FROM dbo.olist_customers_dataset;


-- 2. Orders
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT order_id) AS Unique_IDs,
    COUNT(*) - COUNT(DISTINCT order_id) AS Duplicates
FROM dbo.olist_orders_dataset;


-- 3. Order Items
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CONCAT(order_id, '_', order_item_id)) AS Unique_Keys,
    COUNT(*) - COUNT(DISTINCT CONCAT(order_id, '_', order_item_id)) AS Duplicates
FROM dbo.olist_order_items_dataset;


-- 4. Payments
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT CONCAT(order_id, '_', payment_sequential)) AS Unique_Keys,
    COUNT(*) - COUNT(DISTINCT CONCAT(order_id, '_', payment_sequential)) AS Duplicates
FROM dbo.olist_order_payments_dataset;


-- 5. Reviews
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT review_id) AS Unique_IDs,
    COUNT(*) - COUNT(DISTINCT review_id) AS Duplicates
FROM dbo.olist_order_reviews_dataset;


-- 6. Products
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT product_id) AS Unique_IDs,
    COUNT(*) - COUNT(DISTINCT product_id) AS Duplicates
FROM dbo.olist_products_dataset;


-- 7. Sellers
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT seller_id) AS Unique_IDs,
    COUNT(*) - COUNT(DISTINCT seller_id) AS Duplicates
FROM dbo.olist_sellers_dataset;


-- 8. Category Translation
SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT product_category_name) AS Unique_Categories,
    COUNT(*) - COUNT(DISTINCT product_category_name) AS Duplicates
FROM dbo.product_category_name_translation;




-- 9. CATEGORY TRANSLATION DUPLICATE RECHECK

SELECT
    product_category_name,
    COUNT(*) AS Duplicate_Count
FROM dbo.product_category_name_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;



-- 10. INVESTIGATE DUPLICATE REVIEW IDs

SELECT
    review_id,
    COUNT(*) AS Duplicate_Count
FROM dbo.olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;



-- 11. DUPLICATE REVIEW RECORDS DETAIL CHECK

WITH Duplicate_Reviews AS
(
    SELECT review_id
    FROM dbo.olist_order_reviews_dataset
    GROUP BY review_id
    HAVING COUNT(*) > 1
)

SELECT
    r.*
FROM dbo.olist_order_reviews_dataset r
INNER JOIN Duplicate_Reviews d
    ON r.review_id = d.review_id
ORDER BY r.review_id;