
USE Olist_Ecommerce_Analytics;

-- 1. Total Order Items Count
SELECT
    COUNT(*) AS total_order_items
FROM dbo.olist_order_items_dataset;


-- 2. NULL Values Check
SELECT
    COUNT(*) AS total_rows,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id_null,
    SUM(CASE WHEN order_item_id IS NULL THEN 1 ELSE 0 END) AS order_item_id_null,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS product_id_null,
    SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS seller_id_null,
    SUM(CASE WHEN shipping_limit_date IS NULL THEN 1 ELSE 0 END) AS shipping_date_null,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS price_null,
    SUM(CASE WHEN freight_value IS NULL THEN 1 ELSE 0 END) AS freight_null
FROM dbo.olist_order_items_dataset;


-- 3. Duplicate Order Item Key Check
SELECT
    order_id,
    order_item_id,
    COUNT(*) AS duplicate_count
FROM dbo.olist_order_items_dataset
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;


-- 4. Order Items Per Order Distribution
SELECT
    order_item_id,
    COUNT(*) AS total_items
FROM dbo.olist_order_items_dataset
GROUP BY order_item_id
ORDER BY order_item_id;


-- 5. Price Summary
SELECT
    MIN(price) AS min_price,
    MAX(price) AS max_price,
    AVG(CAST(price AS FLOAT)) AS avg_price,
    SUM(price) AS total_product_value
FROM dbo.olist_order_items_dataset;


-- 6. Freight Value Summary
SELECT
    MIN(freight_value) AS min_freight,
    MAX(freight_value) AS max_freight,
    AVG(CAST(freight_value AS FLOAT)) AS avg_freight,
    SUM(freight_value) AS total_freight_value
FROM dbo.olist_order_items_dataset;


-- 7. Zero or Negative Price Check
SELECT
    COUNT(*) AS invalid_price_count
FROM dbo.olist_order_items_dataset
WHERE price <= 0;


-- 8. Zero or Negative Freight Check
SELECT
    COUNT(*) AS invalid_freight_count
FROM dbo.olist_order_items_dataset
WHERE freight_value < 0;


-- 9. Order Items Count Per Order Summary
SELECT
    MIN(item_count) AS minimum_items_per_order,
    MAX(item_count) AS maximum_items_per_order,
    AVG(CAST(item_count AS FLOAT)) AS average_items_per_order
FROM (
    SELECT
        order_id,
        COUNT(*) AS item_count
    FROM dbo.olist_order_items_dataset
    GROUP BY order_id
) AS order_summary;


-- 10. Shipping Limit Date Chronology Check
SELECT
    COUNT(*) AS invalid_shipping_dates
FROM dbo.olist_order_items_dataset oi
INNER JOIN dbo.olist_orders_dataset o
    ON oi.order_id = o.order_id
WHERE oi.shipping_limit_date < o.order_purchase_timestamp;
