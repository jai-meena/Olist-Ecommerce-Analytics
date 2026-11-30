
# Dataset Description

## 1. Dataset Overview

**Dataset Name:** Brazilian E-Commerce Public Dataset by Olist

**Source:** Kaggle

This dataset contains historical e-commerce transaction data from Olist, a Brazilian online marketplace.

It consists of nine CSV files covering customers, orders, products, sellers, payments, reviews, geolocation, and product category translations.

## 2. Dataset Tables

The project uses the following nine tables:

| No. | Table Name | Rows Imported | Description |
|---|---|---:|---|
| 1 | olist_customers_dataset | 99,441 | Customer information and location |
| 2 | olist_geolocation_dataset | 738,332 | Brazilian geographical coordinates |
| 3 | olist_order_items_dataset | 112,650 | Products included in customer orders |
| 4 | olist_order_payments_dataset | 103,886 | Order payment methods and amounts |
| 5 | olist_order_reviews_dataset | 99,224 | Customer reviews and ratings |
| 6 | olist_orders_dataset | 99,441 | Order details, status and delivery dates |
| 7 | olist_products_dataset | 32,951 | Product information and attributes |
| 8 | olist_sellers_dataset | 3,095 | Seller information and location |
| 9 | product_category_name_translation | 72 | Portuguese-to-English product category translations |

## 3. Database Information

**Database Name:** Olist_Ecommerce_Analytics

**Database Platform:** Microsoft SQL Server

All nine CSV datasets were imported into the SQL Server database for validation and business analysis.

## 4. Important Data Relationships

The main relationships used in the analysis include:

- Customers and Orders
- Orders and Order Items
- Orders and Order Payments
- Orders and Order Reviews
- Products and Order Items
- Sellers and Order Items
- Product Category Translation and Products

The Geolocation table was imported but kept separate from the main relationship model because of repeated ZIP-code prefixes.

## 5. Dataset Usage

The datasets were used for different analytical purposes:

- Customer analysis: customer distribution and repeat purchases.
- Order analysis: order status, sales trends and delivery performance.
- Order item analysis: product revenue, freight and sales volume.
- Payment analysis: payment methods and payment values.
- Review analysis: customer ratings and satisfaction.
- Product analysis: category performance and product attributes.
- Seller analysis: seller information and performance.
- Geolocation analysis: geographical information.
- Category translation: English product category names for reporting.

## 6. Dataset Limitations

- The dataset contains historical records rather than live transactions.
- Customer and seller identifiers are anonymised.
- Some datasets contain multiple records for the same order because of their one-to-many structure.
- Product category translation contains an Unknown or untranslated category in the source data.

## 7. Summary

The nine datasets provide a foundation for analysing historical e-commerce operations, sales performance, customer purchasing behaviour, product categories, payments, deliveries and customer reviews.
