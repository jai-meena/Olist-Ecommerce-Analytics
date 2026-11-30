
USE Olist_Ecommerce_Analytics;
GO

-- 1. Total rows and important column NULL check
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id_null,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS customer_id_null,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS order_status_null,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS purchase_timestamp_null
FROM dbo.olist_orders_dataset;


-- 2. Duplicate Order ID check
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM dbo.olist_orders_dataset
GROUP BY order_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;


-- 3. Order status distribution
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM dbo.olist_orders_dataset
GROUP BY order_status
ORDER BY total_orders DESC;


-- 4. Order date chronology validation
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_approved_at < order_purchase_timestamp THEN 1 ELSE 0 END) AS approval_before_purchase,
    SUM(CASE WHEN order_delivered_carrier_date < order_purchase_timestamp THEN 1 ELSE 0 END) AS carrier_before_purchase,
    SUM(CASE WHEN order_delivered_customer_date < order_delivered_carrier_date THEN 1 ELSE 0 END) AS delivery_before_carrier
FROM dbo.olist_orders_dataset;


-- 5. Date anomalies by order status
SELECT
    order_status,
    SUM(CASE WHEN order_delivered_carrier_date < order_purchase_timestamp THEN 1 ELSE 0 END) AS carrier_before_purchase,
    SUM(CASE WHEN order_delivered_customer_date < order_delivered_carrier_date THEN 1 ELSE 0 END) AS delivery_before_carrier
FROM dbo.olist_orders_dataset
GROUP BY order_status
ORDER BY order_status;


-- 6. Sample records with date chronology anomalies
SELECT TOP 20
    order_id,
    order_status,
    order_purchase_timestamp,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date
FROM dbo.olist_orders_dataset
WHERE
    order_delivered_carrier_date < order_purchase_timestamp
    OR order_delivered_customer_date < order_delivered_carrier_date
ORDER BY order_purchase_timestamp;


-- 7. Late delivery analysis
SELECT
    COUNT(*) AS total_delivered_orders,
    SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END) AS delivered_late,
    SUM(CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date THEN 1 ELSE 0 END) AS delivered_on_time_or_early
FROM dbo.olist_orders_dataset
WHERE order_delivered_customer_date IS NOT NULL;


-- 8. Average and maximum delivery delay
SELECT
    COUNT(*) AS late_orders,
    AVG(CAST(DATEDIFF(DAY, order_estimated_delivery_date, order_delivered_customer_date) AS DECIMAL(10,2))) AS average_delay_days,
    MAX(DATEDIFF(DAY, order_estimated_delivery_date, order_delivered_customer_date)) AS maximum_delay_days
FROM dbo.olist_orders_dataset
WHERE order_delivered_customer_date > order_estimated_delivery_date;


-- 9. Date NULL counts by order status
SELECT
    order_status,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS approval_date_null,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS carrier_date_null,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS customer_delivery_null,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS estimated_delivery_null
FROM dbo.olist_orders_dataset
GROUP BY order_status
ORDER BY order_status;


-- 10. Overall date NULL counts
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS approval_date_null,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS carrier_date_null,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS customer_delivery_null,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS estimated_delivery_null
FROM dbo.olist_orders_dataset;


-- 11. Delivered orders with missing dates
SELECT
    order_id,
    order_status,
    order_approved_at,
    order_delivered_carrier_date,
    order_delivered_customer_date,
    order_estimated_delivery_date
FROM dbo.olist_orders_dataset
WHERE order_status = 'delivered'
AND (
    order_approved_at IS NULL
    OR order_delivered_carrier_date IS NULL
    OR order_delivered_customer_date IS NULL
)
ORDER BY order_id;
