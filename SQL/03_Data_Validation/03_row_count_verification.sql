use Olist_Ecommerce_Analytics
SELECT 'customers' AS Table_Name, COUNT(*) AS Total_Rows
FROM dbo.olist_customers_dataset

UNION ALL

SELECT 'orders', COUNT(*)
FROM dbo.olist_orders_dataset

UNION ALL

SELECT 'order_items', COUNT(*)
FROM dbo.olist_order_items_dataset

UNION ALL

SELECT 'payments', COUNT(*)
FROM dbo.olist_order_payments_dataset

UNION ALL

SELECT 'reviews', COUNT(*)
FROM dbo.olist_order_reviews_dataset

UNION ALL

SELECT 'products', COUNT(*)
FROM dbo.olist_products_dataset

UNION ALL

SELECT 'sellers', COUNT(*)
FROM dbo.olist_sellers_dataset

UNION ALL

SELECT 'geolocation', COUNT(*)
FROM dbo.olist_geolocation_dataset

UNION ALL

SELECT 'category_translation', COUNT(*)
FROM dbo.product_category_name_translation;