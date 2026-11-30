USE Olist_Ecommerce_Analytics;
GO

-- 3. PRODUCTS TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN product_category_name IS NULL THEN 1
        ELSE 0
    END) AS Missing_Category,

    SUM(CASE
        WHEN product_name_lenght IS NULL THEN 1
        ELSE 0
    END) AS Missing_Name_Length,

    SUM(CASE
        WHEN product_description_lenght IS NULL THEN 1
        ELSE 0
    END) AS Missing_Description_Length,

    SUM(CASE
        WHEN product_photos_qty IS NULL THEN 1
        ELSE 0
    END) AS Missing_Photos,

    SUM(CASE
        WHEN product_weight_g IS NULL THEN 1
        ELSE 0
    END) AS Missing_Weight,

    SUM(CASE
        WHEN product_length_cm IS NULL THEN 1
        ELSE 0
    END) AS Missing_Length,

    SUM(CASE
        WHEN product_height_cm IS NULL THEN 1
        ELSE 0
    END) AS Missing_Height,

    SUM(CASE
        WHEN product_width_cm IS NULL THEN 1
        ELSE 0
    END) AS Missing_Width

FROM dbo.olist_products_dataset;


USE Olist_Ecommerce_Analytics;
GO

/* ==========================================
   05 - NULL VALUES VALIDATION
   Project: E-Commerce Business Intelligence
   ========================================== */


-- 1. ORDERS TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN order_approved_at IS NULL THEN 1
        ELSE 0
    END) AS Missing_Approval_Date,

    SUM(CASE
        WHEN order_delivered_carrier_date IS NULL THEN 1
        ELSE 0
    END) AS Missing_Carrier_Date,

    SUM(CASE
        WHEN order_delivered_customer_date IS NULL THEN 1
        ELSE 0
    END) AS Missing_Delivery_Date

FROM dbo.olist_orders_dataset;


-- 2. REVIEWS TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN review_comment_title IS NULL THEN 1
        ELSE 0
    END) AS Missing_Review_Titles,

    SUM(CASE
        WHEN review_comment_message IS NULL THEN 1
        ELSE 0
    END) AS Missing_Review_Messages

FROM dbo.olist_order_reviews_dataset;


-- 4. CUSTOMERS TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN customer_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Customer_ID,

    SUM(CASE
        WHEN customer_unique_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Unique_ID,

    SUM(CASE
        WHEN customer_zip_code_prefix IS NULL THEN 1
        ELSE 0
    END) AS Missing_Zip_Code,

    SUM(CASE
        WHEN customer_city IS NULL THEN 1
        ELSE 0
    END) AS Missing_City,

    SUM(CASE
        WHEN customer_state IS NULL THEN 1
        ELSE 0
    END) AS Missing_State

FROM dbo.olist_customers_dataset;

-- 5. PAYMENTS TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN order_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Order_ID,

    SUM(CASE
        WHEN payment_sequential IS NULL THEN 1
        ELSE 0
    END) AS Missing_Payment_Sequential,

    SUM(CASE
        WHEN payment_type IS NULL THEN 1
        ELSE 0
    END) AS Missing_Payment_Type,

    SUM(CASE
        WHEN payment_installments IS NULL THEN 1
        ELSE 0
    END) AS Missing_Installments,

    SUM(CASE
        WHEN payment_value IS NULL THEN 1
        ELSE 0
    END) AS Missing_Payment_Value

FROM dbo.olist_order_payments_dataset;

-- 6. ORDER ITEMS TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN order_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Order_ID,

    SUM(CASE
        WHEN order_item_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Item_ID,

    SUM(CASE
        WHEN product_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Product_ID,

    SUM(CASE
        WHEN seller_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Seller_ID,

    SUM(CASE
        WHEN shipping_limit_date IS NULL THEN 1
        ELSE 0
    END) AS Missing_Shipping_Date,

    SUM(CASE
        WHEN price IS NULL THEN 1
        ELSE 0
    END) AS Missing_Price,

    SUM(CASE
        WHEN freight_value IS NULL THEN 1
        ELSE 0
    END) AS Missing_Freight

FROM dbo.olist_order_items_dataset;

-- 7. SELLERS TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN seller_id IS NULL THEN 1
        ELSE 0
    END) AS Missing_Seller_ID,

    SUM(CASE
        WHEN seller_zip_code_prefix IS NULL THEN 1
        ELSE 0
    END) AS Missing_Zip_Code,

    SUM(CASE
        WHEN seller_city IS NULL THEN 1
        ELSE 0
    END) AS Missing_City,

    SUM(CASE
        WHEN seller_state IS NULL THEN 1
        ELSE 0
    END) AS Missing_State

FROM dbo.olist_sellers_dataset;

-- 8. CATEGORY TRANSLATION TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN product_category_name IS NULL THEN 1
        ELSE 0
    END) AS Missing_Category_Name,

    SUM(CASE
        WHEN product_category_name_english IS NULL THEN 1
        ELSE 0
    END) AS Missing_English_Name

FROM dbo.product_category_name_translation;

-- 9. GEOLOCATION TABLE NULL VALIDATION

SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE
        WHEN geolocation_zip_code_prefix IS NULL THEN 1
        ELSE 0
    END) AS Missing_Zip_Code,

    SUM(CASE
        WHEN geolocation_lat IS NULL THEN 1
        ELSE 0
    END) AS Missing_Latitude,

    SUM(CASE
        WHEN geolocation_lng IS NULL THEN 1
        ELSE 0
    END) AS Missing_Longitude,

    SUM(CASE
        WHEN geolocation_city IS NULL THEN 1
        ELSE 0
    END) AS Missing_City,

    SUM(CASE
        WHEN geolocation_state IS NULL THEN 1
        ELSE 0
    END) AS Missing_State

FROM dbo.olist_geolocation_dataset;