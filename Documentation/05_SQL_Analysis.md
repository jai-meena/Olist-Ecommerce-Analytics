
# 5. SQL Analysis

## 5.1 Overview

SQL analysis was performed using Microsoft SQL Server and SQL Server Management Studio (SSMS) on the Olist E-Commerce dataset.

The SQL phase focused on database setup, table creation, data validation, business analysis, and final KPI reporting.

## 5.2 Tools Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL

## 5.3 Database Setup and Table Creation

The project database used for analysis was:

`Olist_Ecommerce_Analytics`

The imported Olist datasets were organized into database tables for structured querying and analysis.

## 5.4 Data Validation

Data validation was performed before business analysis to check the structure and consistency of the imported datasets.

The validation scripts covered:

- Row count verification.
- Duplicate key validation.
- NULL value validation.
- Geolocation duplicate validation.
- Foreign key validation.
- Orders data validation.
- Customers data validation.
- Products data validation.
- Sellers data validation.
- Order items validation.
- Payments validation.
- Reviews validation.
- Geolocation validation.
- Product category translation validation.

## 5.5 Business Analysis

Eight SQL business analysis scripts were created.

### 1. Sales Analysis

- Overall sales and revenue analysis.
- Monthly and yearly sales trends.
- Order volume analysis.
- Average order value.
- Revenue-related performance.

### 2. Customer Analysis

- Customer distribution.
- Unique customer analysis.
- One-time and repeat customer behaviour.
- Customer purchase patterns.

### 3. Product Category Analysis

- Product category performance.
- Revenue by product category.
- Items sold by category.
- Average product price.

### 4. Seller Analysis

- Seller performance.
- Seller revenue.
- Seller order and item activity.
- Seller delivery-related performance.

### 5. Payment Analysis

- Payment method distribution.
- Payment value analysis.
- Payment records and order counts.
- Installment-related analysis.

### 6. Order and Delivery Analysis

- Order status analysis.
- Delivery performance.
- Late delivery analysis.
- Average delivery time.
- Monthly delivery trends.

### 7. Review and Customer Satisfaction Analysis

- Overall review summary.
- Review score distribution.
- Positive, neutral, and negative reviews.
- Review scores by order status.
- Review scores for on-time and late deliveries.
- Review response time analysis.
- Monthly review trends.

### 8. Geographical Analysis

- Customer and order distribution by state.
- Sales by customer state.
- Average order value by state.
- State-wise delivery performance.
- Customer review scores by state.
- Top cities by order volume.
- Seller state-wise sales performance.
- Customer state versus seller state analysis.

## 5.6 Final KPI Summary

A separate SQL script was created to calculate final business KPIs, including:

- Total orders.
- Delivered and canceled orders.
- Unique customers.
- Total products and sellers.
- Total reviews and average review score.
- Product revenue and freight value.
- Total sales including freight.
- Average order value.
- Payment performance.
- Delivery performance.
- Customer satisfaction metrics.

The final KPI script also includes a payment-versus-order-item reconciliation query.

## 5.7 Final Business Insights

A separate final business insights script was created to analyze:

1. Yearly sales performance.
2. Customer purchase behaviour.
3. Top 10 product categories by revenue.
4. Payment method performance.
5. Delivery performance versus customer satisfaction.
6. Top 10 customer states by sales.

## 5.8 SQL Project Structure

| Folder | Purpose |
|---|---|
| `01_Database_Setup` | Database verification |
| `02_Table_Creation` | Table creation |
| `03_Data_Validation` | Data quality and relationship checks |
| `04_Business_Analysis` | Business-focused SQL queries |
| `05_Final_Results` | Final KPIs and business insights |

## 5.9 Outcome

The SQL phase established the project database, validated the imported datasets, and developed business-focused queries across sales, customers, products, sellers, payments, delivery, reviews, and geographical performance.

The final SQL scripts provide structured KPI summaries and business insights for further analysis and reporting in Excel and Power BI.
