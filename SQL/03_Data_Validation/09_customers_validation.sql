USE Olist_Ecommerce_Analytics;
GO

-- 1. Total Customers Count

SELECT
    COUNT(*) AS total_customers
FROM dbo.olist_customers_dataset;



-- 2. Duplicate Customer ID Check

SELECT
    customer_id,
    COUNT(*) AS duplicate_count
FROM dbo.olist_customers_dataset
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;



-- 3. Customers NULL Values Check

SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS customer_id_null,
    SUM(CASE WHEN customer_unique_id IS NULL THEN 1 ELSE 0 END) AS customer_unique_id_null,
    SUM(CASE WHEN customer_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS zip_code_null,
    SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END) AS city_null,
    SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END) AS state_null
FROM dbo.olist_customers_dataset;



-- 4. Unique Customers Check

SELECT
    COUNT(DISTINCT customer_unique_id) AS unique_customers,
    COUNT(DISTINCT customer_id) AS customer_ids
FROM dbo.olist_customers_dataset;



-- 5. Customer Distribution by State

SELECT
    customer_state,
    COUNT(*) AS total_customers
FROM dbo.olist_customers_dataset
GROUP BY customer_state
ORDER BY total_customers DESC;



-- 6. Customer Distribution by City

SELECT
    customer_city,
    COUNT(*) AS total_customers
FROM dbo.olist_customers_dataset
GROUP BY customer_city
ORDER BY total_customers DESC;


-- 7. Customer ZIP Code Prefix Check
SELECT
    MIN(customer_zip_code_prefix) AS minimum_zip,
    MAX(customer_zip_code_prefix) AS maximum_zip,
    COUNT(DISTINCT customer_zip_code_prefix) AS unique_zip_prefixes
FROM dbo.olist_customers_dataset;



-- 8. Customer City and State Blank Values Check
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(customer_city)) = '' THEN 1 ELSE 0 END) AS blank_city,
    SUM(CASE WHEN LTRIM(RTRIM(customer_state)) = '' THEN 1 ELSE 0 END) AS blank_state
FROM dbo.olist_customers_dataset;