
USE Olist_Ecommerce_Analytics;
GO

-- 1. Total Sellers Count
SELECT
    COUNT(*) AS total_sellers
FROM dbo.olist_sellers_dataset;


-- 2. Duplicate Seller ID Check
SELECT
    seller_id,
    COUNT(*) AS duplicate_count
FROM dbo.olist_sellers_dataset
GROUP BY seller_id
HAVING COUNT(*) > 1;


-- 3. NULL Values Check
SELECT
    COUNT(*) AS total_sellers,
    SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS seller_id_null,
    SUM(CASE WHEN seller_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS zip_code_null,
    SUM(CASE WHEN seller_city IS NULL THEN 1 ELSE 0 END) AS city_null,
    SUM(CASE WHEN seller_state IS NULL THEN 1 ELSE 0 END) AS state_null
FROM dbo.olist_sellers_dataset;


-- 4. Seller Distribution by State
SELECT
    seller_state,
    COUNT(*) AS total_sellers
FROM dbo.olist_sellers_dataset
GROUP BY seller_state
ORDER BY total_sellers DESC;


-- 5. Seller Distribution by City
SELECT
    seller_city,
    COUNT(*) AS total_sellers
FROM dbo.olist_sellers_dataset
GROUP BY seller_city
ORDER BY total_sellers DESC;


-- 6. Seller ZIP Code Summary
SELECT
    MIN(seller_zip_code_prefix) AS minimum_zip,
    MAX(seller_zip_code_prefix) AS maximum_zip,
    COUNT(DISTINCT seller_zip_code_prefix) AS unique_zip_prefixes
FROM dbo.olist_sellers_dataset;


-- 7. Blank City and State Check
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(seller_city)) = '' THEN 1 ELSE 0 END) AS blank_city,
    SUM(CASE WHEN LTRIM(RTRIM(seller_state)) = '' THEN 1 ELSE 0 END) AS blank_state
FROM dbo.olist_sellers_dataset;


-- 8. Seller ZIP Code NULL and Non-NULL Count
SELECT
    SUM(CASE WHEN seller_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS null_zip_codes,
    SUM(CASE WHEN seller_zip_code_prefix IS NOT NULL THEN 1 ELSE 0 END) AS non_null_zip_codes
FROM dbo.olist_sellers_dataset;
