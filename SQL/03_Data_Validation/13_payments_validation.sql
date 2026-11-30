
USE Olist_Ecommerce_Analytics;

-- 1. Total Payments Count
SELECT
    COUNT(*) AS total_payments
FROM dbo.olist_order_payments_dataset;


-- 2. NULL Values Check
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id_null,
    SUM(CASE WHEN payment_sequential IS NULL THEN 1 ELSE 0 END) AS payment_sequential_null,
    SUM(CASE WHEN payment_type IS NULL THEN 1 ELSE 0 END) AS payment_type_null,
    SUM(CASE WHEN payment_installments IS NULL THEN 1 ELSE 0 END) AS installments_null,
    SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS payment_value_null
FROM dbo.olist_order_payments_dataset;


-- 3. Duplicate Payment Key Check
SELECT
    order_id,
    payment_sequential,
    COUNT(*) AS duplicate_count
FROM dbo.olist_order_payments_dataset
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;


-- 4. Payment Type Distribution
SELECT
    payment_type,
    COUNT(*) AS total_payments
FROM dbo.olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_payments DESC;


-- 5. Payment Value Summary
SELECT
    MIN(payment_value) AS min_payment,
    MAX(payment_value) AS max_payment,
    AVG(CAST(payment_value AS FLOAT)) AS avg_payment,
    SUM(payment_value) AS total_payment_value
FROM dbo.olist_order_payments_dataset;


-- 6. Payment Installments Summary
SELECT
    MIN(payment_installments) AS min_installments,
    MAX(payment_installments) AS max_installments,
    AVG(CAST(payment_installments AS FLOAT)) AS avg_installments
FROM dbo.olist_order_payments_dataset;


-- 7. Zero or Negative Payment Value Check
SELECT
    COUNT(*) AS invalid_payment_count
FROM dbo.olist_order_payments_dataset
WHERE payment_value <= 0;


-- 8. Zero or Negative Installments Check
SELECT
    COUNT(*) AS invalid_installments_count
FROM dbo.olist_order_payments_dataset
WHERE payment_installments <= 0;


-- 9. Payment Type Blank Values Check
SELECT
    COUNT(*) AS blank_payment_types
FROM dbo.olist_order_payments_dataset
WHERE LTRIM(RTRIM(payment_type)) = '';


-- 10. Payment Records Per Order Summary
SELECT
    MIN(payment_count) AS min_payments_per_order,
    MAX(payment_count) AS max_payments_per_order,
    AVG(CAST(payment_count AS FLOAT)) AS avg_payments_per_order
FROM (
    SELECT
        order_id,
        COUNT(*) AS payment_count
    FROM dbo.olist_order_payments_dataset
    GROUP BY order_id
) AS payment_summary;


-- 11. Details of Zero or Negative Payment Installments

SELECT
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
FROM dbo.olist_order_payments_dataset
WHERE payment_installments <= 0;