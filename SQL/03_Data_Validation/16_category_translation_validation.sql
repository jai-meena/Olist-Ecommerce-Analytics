
USE Olist_Ecommerce_Analytics;
-- 1. Total Category Translation Records
SELECT
    COUNT(*) AS total_records
FROM dbo.product_category_name_translation;


-- 2. NULL Values Check
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS category_name_null,
    SUM(CASE WHEN product_category_name_english IS NULL THEN 1 ELSE 0 END) AS english_name_null
FROM dbo.product_category_name_translation;


-- 3. Duplicate Portuguese Category Check
SELECT
    product_category_name,
    COUNT(*) AS duplicate_count
FROM dbo.product_category_name_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;


-- 4. Duplicate English Category Check
SELECT
    product_category_name_english,
    COUNT(*) AS duplicate_count
FROM dbo.product_category_name_translation
GROUP BY product_category_name_english
HAVING COUNT(*) > 1;


-- 5. Category Translation Mapping
SELECT
    product_category_name,
    product_category_name_english
FROM dbo.product_category_name_translation
ORDER BY product_category_name;


-- 6. Blank Category Names Check
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(product_category_name)) = ''
        THEN 1 ELSE 0 END) AS blank_portuguese_names,
    SUM(CASE WHEN LTRIM(RTRIM(product_category_name_english)) = ''
        THEN 1 ELSE 0 END) AS blank_english_names
FROM dbo.product_category_name_translation;


-- 7. Category Translation Unique Counts
SELECT
    COUNT(DISTINCT product_category_name) AS unique_portuguese_categories,
    COUNT(DISTINCT product_category_name_english) AS unique_english_categories
FROM dbo.product_category_name_translation;
