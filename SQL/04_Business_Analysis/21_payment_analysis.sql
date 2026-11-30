
USE Olist_Ecommerce_Analytics;

-- =============================================
-- 1. Overall Payment Summary
-- =============================================
SELECT
    COUNT(*) AS total_payment_records,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(payment_value) AS total_payment_value,
    AVG(payment_value) AS avg_payment_value
FROM dbo.olist_order_payments_dataset;


-- =============================================
-- 2. Payment Methods Distribution
-- =============================================
SELECT
    payment_type,
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(payment_value) AS total_payment_value
FROM dbo.olist_order_payments_dataset
GROUP BY payment_type
ORDER BY total_payment_value DESC;


-- =============================================
-- 3. Payment Method Percentage
-- =============================================
SELECT
    payment_type,
    COUNT(*) AS total_records,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS record_percentage
FROM dbo.olist_order_payments_dataset
GROUP BY payment_type
ORDER BY record_percentage DESC;


-- =============================================
-- 4. Installments Distribution
-- =============================================
SELECT
    payment_installments,
    COUNT(*) AS total_records,
    SUM(payment_value) AS total_payment_value
FROM dbo.olist_order_payments_dataset
GROUP BY payment_installments
ORDER BY payment_installments;


-- =============================================
-- 5. Average Payment Value by Payment Method
-- =============================================
SELECT
    payment_type,
    COUNT(*) AS total_records,
    CAST(AVG(payment_value) AS DECIMAL(12,2)) AS avg_payment_value
FROM dbo.olist_order_payments_dataset
GROUP BY payment_type
ORDER BY avg_payment_value DESC;


-- =============================================
-- 6. Payment Value by Installment Group
-- =============================================
SELECT
    CASE
        WHEN payment_installments = 0 THEN '0 Installments'
        WHEN payment_installments = 1 THEN '1 Installment'
        WHEN payment_installments BETWEEN 2 AND 6 THEN '2-6 Installments'
        WHEN payment_installments BETWEEN 7 AND 12 THEN '7-12 Installments'
        ELSE '13+ Installments'
    END AS installment_group,
    COUNT(*) AS total_records,
    SUM(payment_value) AS total_payment_value,
    CAST(AVG(payment_value) AS DECIMAL(12,2)) AS avg_payment_value
FROM dbo.olist_order_payments_dataset
GROUP BY
    CASE
        WHEN payment_installments = 0 THEN '0 Installments'
        WHEN payment_installments = 1 THEN '1 Installment'
        WHEN payment_installments BETWEEN 2 AND 6 THEN '2-6 Installments'
        WHEN payment_installments BETWEEN 7 AND 12 THEN '7-12 Installments'
        ELSE '13+ Installments'
    END
ORDER BY
    MIN(payment_installments);


-- =============================================
-- 7. Highest Payment Orders
-- =============================================
SELECT TOP 10
    order_id,
    SUM(payment_value) AS total_payment_value,
    COUNT(*) AS payment_records,
    MAX(payment_installments) AS max_installments
FROM dbo.olist_order_payments_dataset
GROUP BY order_id
ORDER BY total_payment_value DESC;


-- =============================================
-- 8. Payment Reconciliation
-- Compare order item total with payment total
-- =============================================
WITH OrderItems AS
(
    SELECT
        order_id,
        SUM(price + freight_value) AS item_total
    FROM dbo.olist_order_items_dataset
    GROUP BY order_id
),
OrderPayments AS
(
    SELECT
        order_id,
        SUM(payment_value) AS payment_total
    FROM dbo.olist_order_payments_dataset
    GROUP BY order_id
)
SELECT
    COUNT(*) AS matched_orders,
    SUM(item_total) AS total_item_value,
    SUM(payment_total) AS total_payment_value,
    SUM(payment_total - item_total) AS total_difference,
    SUM(CASE
        WHEN ABS(payment_total - item_total) > 0.01 THEN 1
        ELSE 0
    END) AS orders_with_difference
FROM OrderItems oi
INNER JOIN OrderPayments op
    ON oi.order_id = op.order_id;
