
USE Olist_Ecommerce_Analytics;

-- 1. Total Reviews Count
SELECT
    COUNT(*) AS total_reviews
FROM dbo.olist_order_reviews_dataset;


-- 2. NULL Values Check
SELECT
    COUNT(*) AS total_reviews,
    SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS review_id_null,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS order_id_null,
    SUM(CASE WHEN review_score IS NULL THEN 1 ELSE 0 END) AS score_null,
    SUM(CASE WHEN review_comment_title IS NULL THEN 1 ELSE 0 END) AS title_null,
    SUM(CASE WHEN review_comment_message IS NULL THEN 1 ELSE 0 END) AS message_null,
    SUM(CASE WHEN review_creation_date IS NULL THEN 1 ELSE 0 END) AS creation_date_null,
    SUM(CASE WHEN review_answer_timestamp IS NULL THEN 1 ELSE 0 END) AS answer_timestamp_null
FROM dbo.olist_order_reviews_dataset;


-- 3. Duplicate Review ID Check
SELECT
    review_id,
    COUNT(*) AS duplicate_count
FROM dbo.olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(*) > 1;


-- 4. Review Score Distribution
SELECT
    review_score,
    COUNT(*) AS total_reviews
FROM dbo.olist_order_reviews_dataset
GROUP BY review_score
ORDER BY review_score;


-- 5. Review Score Summary
SELECT
    MIN(review_score) AS minimum_score,
    MAX(review_score) AS maximum_score,
    AVG(CAST(review_score AS FLOAT)) AS average_score
FROM dbo.olist_order_reviews_dataset;


-- 6. Invalid Review Score Check
SELECT
    COUNT(*) AS invalid_score_count
FROM dbo.olist_order_reviews_dataset
WHERE review_score < 1 OR review_score > 5;


-- 7. Blank Review Comments Check
SELECT
    SUM(CASE
        WHEN review_comment_title IS NOT NULL
         AND LTRIM(RTRIM(review_comment_title)) = ''
        THEN 1 ELSE 0
    END) AS blank_titles,
    SUM(CASE
        WHEN review_comment_message IS NOT NULL
         AND LTRIM(RTRIM(review_comment_message)) = ''
        THEN 1 ELSE 0
    END) AS blank_messages
FROM dbo.olist_order_reviews_dataset;


-- 8. Review Date Chronology Check
SELECT
    COUNT(*) AS invalid_review_dates
FROM dbo.olist_order_reviews_dataset
WHERE review_answer_timestamp < review_creation_date;


-- 9. Review Comments Availability
SELECT
    SUM(CASE WHEN review_comment_title IS NOT NULL THEN 1 ELSE 0 END) AS non_null_titles,
    SUM(CASE WHEN review_comment_message IS NOT NULL THEN 1 ELSE 0 END) AS non_null_messages
FROM dbo.olist_order_reviews_dataset;


-- 10. Reviews Per Order Check
SELECT
    MIN(review_count) AS min_reviews_per_order,
    MAX(review_count) AS max_reviews_per_order,
    AVG(CAST(review_count AS FLOAT)) AS avg_reviews_per_order
FROM (
    SELECT
        order_id,
        COUNT(*) AS review_count
    FROM dbo.olist_order_reviews_dataset
    GROUP BY order_id
) AS review_summary;


-- 11. Duplicate Review ID and Order ID Combination Check

SELECT
    review_id,
    order_id,
    COUNT(*) AS duplicate_count
FROM dbo.olist_order_reviews_dataset
GROUP BY review_id, order_id
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

-- 12. Review IDs Associated with Multiple Orders

SELECT
    review_id,
    COUNT(DISTINCT order_id) AS different_orders,
    COUNT(*) AS total_records
FROM dbo.olist_order_reviews_dataset
GROUP BY review_id
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY total_records DESC;