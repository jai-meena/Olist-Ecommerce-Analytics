
USE Olist_Ecommerce_Analytics;
GO

-- 1. Total Products Count
SELECT
    COUNT(*) AS total_products
FROM dbo.olist_products_dataset;


-- 2. Duplicate Product ID Check
SELECT
    product_id,
    COUNT(*) AS duplicate_count
FROM dbo.olist_products_dataset
GROUP BY product_id
HAVING COUNT(*) > 1;


-- 3. NULL Values Check
SELECT
    COUNT(*) AS total_products,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS product_id_null,
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS category_null,
    SUM(CASE WHEN product_name_lenght IS NULL THEN 1 ELSE 0 END) AS name_length_null,
    SUM(CASE WHEN product_description_lenght IS NULL THEN 1 ELSE 0 END) AS description_length_null,
    SUM(CASE WHEN product_photos_qty IS NULL THEN 1 ELSE 0 END) AS photos_qty_null,
    SUM(CASE WHEN product_weight_g IS NULL THEN 1 ELSE 0 END) AS weight_null,
    SUM(CASE WHEN product_length_cm IS NULL THEN 1 ELSE 0 END) AS length_null,
    SUM(CASE WHEN product_height_cm IS NULL THEN 1 ELSE 0 END) AS height_null,
    SUM(CASE WHEN product_width_cm IS NULL THEN 1 ELSE 0 END) AS width_null
FROM dbo.olist_products_dataset;


-- 4. Product Category Distribution
SELECT
    product_category_name,
    COUNT(*) AS total_products
FROM dbo.olist_products_dataset
GROUP BY product_category_name
ORDER BY total_products DESC;


-- 5. Product Dimension and Weight Summary
SELECT
    MIN(product_weight_g) AS min_weight,
    MAX(product_weight_g) AS max_weight,
    AVG(CAST(product_weight_g AS FLOAT)) AS avg_weight,
    MIN(product_length_cm) AS min_length,
    MAX(product_length_cm) AS max_length,
    MIN(product_height_cm) AS min_height,
    MAX(product_height_cm) AS max_height,
    MIN(product_width_cm) AS min_width,
    MAX(product_width_cm) AS max_width
FROM dbo.olist_products_dataset;


-- 6. Invalid or Non-Positive Product Measurements
SELECT
    SUM(CASE WHEN product_weight_g <= 0 THEN 1 ELSE 0 END) AS invalid_weight,
    SUM(CASE WHEN product_length_cm <= 0 THEN 1 ELSE 0 END) AS invalid_length,
    SUM(CASE WHEN product_height_cm <= 0 THEN 1 ELSE 0 END) AS invalid_height,
    SUM(CASE WHEN product_width_cm <= 0 THEN 1 ELSE 0 END) AS invalid_width
FROM dbo.olist_products_dataset;


-- 7. Blank Product Category Check
SELECT
    COUNT(*) AS blank_category_count
FROM dbo.olist_products_dataset
WHERE product_category_name IS NOT NULL
  AND LTRIM(RTRIM(product_category_name)) = '';


-- 8. Product Category NULL and Non-NULL Count
SELECT
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS null_categories,
    SUM(CASE WHEN product_category_name IS NOT NULL THEN 1 ELSE 0 END) AS non_null_categories
FROM dbo.olist_products_dataset;


-- 9. Products with Zero or Invalid Weight Check
-- Purpose: Identify products having zero or negative weight

SELECT
    product_id,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM dbo.olist_products_dataset
WHERE product_weight_g <= 0;