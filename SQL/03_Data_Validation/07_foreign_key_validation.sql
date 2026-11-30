USE Olist_Ecommerce_Analytics;
GO

-- 1. ORDERS TO CUSTOMERS ORPHAN VALIDATION

SELECT
    COUNT(*) AS Total_Orders,

    COUNT(DISTINCT o.customer_id) AS Unique_Customer_IDs,

    COUNT(DISTINCT CASE
        WHEN c.customer_id IS NULL THEN o.customer_id
    END) AS Orphan_Customer_IDs,

    COUNT(CASE
        WHEN c.customer_id IS NULL THEN 1
    END) AS Orders_With_Missing_Customer

FROM dbo.olist_orders_dataset o

LEFT JOIN dbo.olist_customers_dataset c
    ON o.customer_id = c.customer_id;



    -- 2. ORDER ITEMS TO ORDERS ORPHAN VALIDATION

SELECT
    COUNT(*) AS Total_Order_Items,

    COUNT(DISTINCT oi.order_id) AS Unique_Order_IDs,

    COUNT(DISTINCT CASE
        WHEN o.order_id IS NULL THEN oi.order_id
    END) AS Orphan_Order_IDs,

    COUNT(CASE
        WHEN o.order_id IS NULL THEN 1
    END) AS Items_With_Missing_Order

FROM dbo.olist_order_items_dataset oi

LEFT JOIN dbo.olist_orders_dataset o
    ON oi.order_id = o.order_id;



    -- 3. PAYMENTS TO ORDERS ORPHAN VALIDATION

SELECT
    COUNT(*) AS Total_Payments,

    COUNT(DISTINCT p.order_id) AS Unique_Order_IDs,

    COUNT(DISTINCT CASE
        WHEN o.order_id IS NULL THEN p.order_id
    END) AS Orphan_Order_IDs,

    COUNT(CASE
        WHEN o.order_id IS NULL THEN 1
    END) AS Payments_With_Missing_Order

FROM dbo.olist_order_payments_dataset p

LEFT JOIN dbo.olist_orders_dataset o
    ON p.order_id = o.order_id;



    -- 4. REVIEWS TO ORDERS ORPHAN VALIDATION

SELECT
    COUNT(*) AS Total_Reviews,

    COUNT(DISTINCT r.order_id) AS Unique_Order_IDs,

    COUNT(DISTINCT CASE
        WHEN o.order_id IS NULL THEN r.order_id
    END) AS Orphan_Order_IDs,

    COUNT(CASE
        WHEN o.order_id IS NULL THEN 1
    END) AS Reviews_With_Missing_Order

FROM dbo.olist_order_reviews_dataset r

LEFT JOIN dbo.olist_orders_dataset o
    ON r.order_id = o.order_id;



    -- 5. ORDER ITEMS TO PRODUCTS ORPHAN VALIDATION

SELECT
    COUNT(*) AS Total_Order_Items,

    COUNT(DISTINCT oi.product_id) AS Unique_Product_IDs,

    COUNT(DISTINCT CASE
        WHEN p.product_id IS NULL THEN oi.product_id
    END) AS Orphan_Product_IDs,

    COUNT(CASE
        WHEN p.product_id IS NULL THEN 1
    END) AS Items_With_Missing_Product

FROM dbo.olist_order_items_dataset oi

LEFT JOIN dbo.olist_products_dataset p
    ON oi.product_id = p.product_id;



    -- 6. ORDER ITEMS TO SELLERS ORPHAN VALIDATION

SELECT
    COUNT(*) AS Total_Order_Items,

    COUNT(DISTINCT oi.seller_id) AS Unique_Seller_IDs,

    COUNT(DISTINCT CASE
        WHEN s.seller_id IS NULL THEN oi.seller_id
    END) AS Orphan_Seller_IDs,

    COUNT(CASE
        WHEN s.seller_id IS NULL THEN 1
    END) AS Items_With_Missing_Seller

FROM dbo.olist_order_items_dataset oi

LEFT JOIN dbo.olist_sellers_dataset s
    ON oi.seller_id = s.seller_id;


    -- 7. PRODUCTS TO CATEGORY TRANSLATION ORPHAN VALIDATION

SELECT
    COUNT(*) AS Total_Products,

    COUNT(DISTINCT p.product_category_name) AS Unique_Category_Names,

    COUNT(DISTINCT CASE
        WHEN t.product_category_name IS NULL
        THEN p.product_category_name
    END) AS Orphan_Category_Names,

    COUNT(CASE
        WHEN p.product_category_name IS NOT NULL
         AND t.product_category_name IS NULL
        THEN 1
    END) AS Products_With_Unmatched_Category,

    COUNT(CASE
        WHEN p.product_category_name IS NULL
        THEN 1
    END) AS Products_With_Missing_Category

FROM dbo.olist_products_dataset p

LEFT JOIN dbo.product_category_name_translation t
    ON p.product_category_name = t.product_category_name;



    -- 8. IDENTIFY UNMATCHED PRODUCT CATEGORIES

SELECT
    p.product_category_name,
    COUNT(*) AS Affected_Products

FROM dbo.olist_products_dataset p

LEFT JOIN dbo.product_category_name_translation t
    ON p.product_category_name = t.product_category_name

WHERE p.product_category_name IS NOT NULL
  AND t.product_category_name IS NULL

GROUP BY
    p.product_category_name

ORDER BY
    Affected_Products DESC;