
USE Olist_Ecommerce_Analytics;

-- 1. Total Revenue, Total Orders and Average Order Value
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(price) AS total_product_revenue,
    SUM(freight_value) AS total_freight_value,
    SUM(price + freight_value) AS total_revenue,
    AVG(price + freight_value) AS avg_order_item_value
FROM dbo.olist_order_items_dataset;




-- 2. Monthly Sales Trend
SELECT
    YEAR(o.order_purchase_timestamp) AS sales_year,
    MONTH(o.order_purchase_timestamp) AS sales_month,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.price) AS product_revenue,
    SUM(oi.freight_value) AS freight_revenue,
    SUM(oi.price + oi.freight_value) AS total_revenue
FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_order_items_dataset oi
    ON o.order_id = oi.order_id
WHERE o.order_status <> 'canceled'
GROUP BY
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    sales_year,
    sales_month;


-- 3. Yearly Sales Performance
SELECT
    YEAR(o.order_purchase_timestamp) AS sales_year,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.price) AS product_revenue,
    SUM(oi.freight_value) AS freight_revenue,
    SUM(oi.price + oi.freight_value) AS total_revenue
FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_order_items_dataset oi
    ON o.order_id = oi.order_id
WHERE o.order_status <> 'canceled'
GROUP BY YEAR(o.order_purchase_timestamp)
ORDER BY sales_year;


-- 4. Top 10 Highest Revenue Orders
SELECT TOP 10
    order_id,
    SUM(price) AS product_revenue,
    SUM(freight_value) AS freight_value,
    SUM(price + freight_value) AS order_revenue
FROM dbo.olist_order_items_dataset
GROUP BY order_id
ORDER BY order_revenue DESC;


-- 5. Average Order Value
SELECT
    AVG(order_revenue) AS average_order_value
FROM (
    SELECT
        order_id,
        SUM(price + freight_value) AS order_revenue
    FROM dbo.olist_order_items_dataset
    GROUP BY order_id
) AS order_summary;


-- 6. Revenue by Order Status
SELECT
    o.order_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price + oi.freight_value) AS total_revenue
FROM dbo.olist_orders_dataset o
INNER JOIN dbo.olist_order_items_dataset oi
    ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY total_revenue DESC;


-- 7. Monthly Revenue Growth
WITH monthly_sales AS (
    SELECT
        YEAR(o.order_purchase_timestamp) AS sales_year,
        MONTH(o.order_purchase_timestamp) AS sales_month,
        SUM(oi.price + oi.freight_value) AS total_revenue
    FROM dbo.olist_orders_dataset o
    INNER JOIN dbo.olist_order_items_dataset oi
        ON o.order_id = oi.order_id
    WHERE o.order_status <> 'canceled'
    GROUP BY
        YEAR(o.order_purchase_timestamp),
        MONTH(o.order_purchase_timestamp)
)
SELECT
    sales_year,
    sales_month,
    total_revenue,
    LAG(total_revenue) OVER (
        ORDER BY sales_year, sales_month
    ) AS previous_month_revenue,
    CAST(
        (total_revenue - LAG(total_revenue) OVER (
            ORDER BY sales_year, sales_month
        )) * 100.0
        / NULLIF(LAG(total_revenue) OVER (
            ORDER BY sales_year, sales_month
        ), 0)
        AS DECIMAL(10,2)
    ) AS revenue_growth_percentage
FROM monthly_sales
ORDER BY sales_year, sales_month;


-- 8. Corrected Monthly Revenue Growth

WITH monthly_sales AS (
    SELECT
        DATEFROMPARTS(
            YEAR(o.order_purchase_timestamp),
            MONTH(o.order_purchase_timestamp),
            1
        ) AS sales_month,
        SUM(oi.price + oi.freight_value) AS total_revenue
    FROM dbo.olist_orders_dataset o
    INNER JOIN dbo.olist_order_items_dataset oi
        ON o.order_id = oi.order_id
    WHERE o.order_status <> 'canceled'
    GROUP BY
        DATEFROMPARTS(
            YEAR(o.order_purchase_timestamp),
            MONTH(o.order_purchase_timestamp),
            1
        )
),
month_calendar AS (
    SELECT CAST('2016-09-01' AS DATE) AS sales_month

    UNION ALL

    SELECT DATEADD(MONTH, 1, sales_month)
    FROM month_calendar
    WHERE sales_month < '2018-09-01'
),
complete_sales AS (
    SELECT
        mc.sales_month,
        ISNULL(ms.total_revenue, 0) AS total_revenue
    FROM month_calendar mc
    LEFT JOIN monthly_sales ms
        ON mc.sales_month = ms.sales_month
),
growth AS (
    SELECT
        sales_month,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM complete_sales
)
SELECT
    YEAR(sales_month) AS sales_year,
    MONTH(sales_month) AS sales_month,
    total_revenue,
    previous_month_revenue,
    CAST(
        (total_revenue - previous_month_revenue) * 100.0
        / NULLIF(previous_month_revenue, 0)
        AS DECIMAL(10,2)
    ) AS revenue_growth_percentage
FROM growth
ORDER BY sales_year, sales_month
OPTION (MAXRECURSION 100);