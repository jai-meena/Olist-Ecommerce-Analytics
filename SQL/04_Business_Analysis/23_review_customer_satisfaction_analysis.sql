
USE Olist_Ecommerce_Analytics;


-- =============================================
-- 1. Overall Review Summary
-- =============================================
SELECT
    COUNT(*) AS total_reviews,
    COUNT(DISTINCT order_id) AS reviewed_orders,
    CAST(AVG(CAST(review_score AS DECIMAL(10,2)))
        AS DECIMAL(10,2)) AS avg_review_score,
    MIN(review_score) AS min_review_score,
    MAX(review_score) AS max_review_score
FROM dbo.olist_order_reviews_dataset;


-- =============================================
-- 2. Review Score Distribution
-- =============================================
SELECT
    review_score,
    COUNT(*) AS total_reviews,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS review_percentage
FROM dbo.olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score DESC;


-- =============================================
-- 3. Positive, Neutral and Negative Reviews
-- Positive = 4-5, Neutral = 3, Negative = 1-2
-- =============================================
SELECT
    CASE
        WHEN review_score IN (4, 5) THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        WHEN review_score IN (1, 2) THEN 'Negative'
    END AS review_category,
    COUNT(*) AS total_reviews,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS review_percentage
FROM dbo.olist_order_reviews_dataset
GROUP BY
    CASE
        WHEN review_score IN (4, 5) THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        WHEN review_score IN (1, 2) THEN 'Negative'
    END
ORDER BY total_reviews DESC;


-- =============================================
-- 4. Average Review Score by Order Status
-- =============================================
SELECT
    o.order_status,
    COUNT(*) AS total_reviews,
    CAST(AVG(CAST(r.review_score AS DECIMAL(10,2)))
        AS DECIMAL(10,2)) AS avg_review_score
FROM dbo.olist_order_reviews_dataset r
INNER JOIN dbo.olist_orders_dataset o
    ON r.order_id = o.order_id
GROUP BY o.order_status
ORDER BY avg_review_score DESC;


-- =============================================
-- 5. Review Score: On-Time vs Late Delivery
-- =============================================
SELECT
    CASE
        WHEN o.order_delivered_customer_date
             <= o.order_estimated_delivery_date
        THEN 'On Time or Early'
        ELSE 'Late'
    END AS delivery_status,
    COUNT(*) AS total_reviews,
    CAST(AVG(CAST(r.review_score AS DECIMAL(10,2)))
        AS DECIMAL(10,2)) AS avg_review_score
FROM dbo.olist_order_reviews_dataset r
INNER JOIN dbo.olist_orders_dataset o
    ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY
    CASE
        WHEN o.order_delivered_customer_date
             <= o.order_estimated_delivery_date
        THEN 'On Time or Early'
        ELSE 'Late'
    END;


-- =============================================
-- 6. Average Review Response Time by Score
-- Time from review creation to seller response
-- =============================================
SELECT
    review_score,
    COUNT(*) AS total_reviews,
    COUNT(review_answer_timestamp) AS answered_reviews,
    CAST(
        AVG(CAST(DATEDIFF(
            DAY,
            review_creation_date,
            review_answer_timestamp
        ) AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS avg_response_days
FROM dbo.olist_order_reviews_dataset
WHERE review_creation_date IS NOT NULL
  AND review_answer_timestamp IS NOT NULL
GROUP BY review_score
ORDER BY review_score DESC;


-- =============================================
-- 7. Monthly Review Trend and Average Rating
-- =============================================
SELECT
    YEAR(review_creation_date) AS review_year,
    MONTH(review_creation_date) AS review_month,
    COUNT(*) AS total_reviews,
    CAST(AVG(CAST(review_score AS DECIMAL(10,2)))
        AS DECIMAL(10,2)) AS avg_review_score
FROM dbo.olist_order_reviews_dataset
WHERE review_creation_date IS NOT NULL
GROUP BY
    YEAR(review_creation_date),
    MONTH(review_creation_date)
ORDER BY review_year, review_month;


-- =============================================
-- 8. Review Score by Delivery Time
-- Delivered orders only
-- =============================================
WITH DeliveryData AS
(
    SELECT
        r.review_score,
        DATEDIFF(
            DAY,
            o.order_purchase_timestamp,
            o.order_delivered_customer_date
        ) AS delivery_days
    FROM dbo.olist_order_reviews_dataset r
    INNER JOIN dbo.olist_orders_dataset o
        ON r.order_id = o.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_purchase_timestamp IS NOT NULL
      AND o.order_delivered_customer_date IS NOT NULL
)
SELECT
    CASE
        WHEN delivery_days <= 7 THEN '0-7 Days'
        WHEN delivery_days <= 14 THEN '8-14 Days'
        WHEN delivery_days <= 21 THEN '15-21 Days'
        WHEN delivery_days <= 30 THEN '22-30 Days'
        ELSE '31+ Days'
    END AS delivery_time_group,
    COUNT(*) AS total_reviews,
    CAST(AVG(CAST(review_score AS DECIMAL(10,2)))
        AS DECIMAL(10,2)) AS avg_review_score
FROM DeliveryData
GROUP BY
    CASE
        WHEN delivery_days <= 7 THEN '0-7 Days'
        WHEN delivery_days <= 14 THEN '8-14 Days'
        WHEN delivery_days <= 21 THEN '15-21 Days'
        WHEN delivery_days <= 30 THEN '22-30 Days'
        ELSE '31+ Days'
    END
ORDER BY
    MIN(delivery_days);
