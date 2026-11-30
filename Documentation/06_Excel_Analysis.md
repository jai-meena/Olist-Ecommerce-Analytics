
# 6. Excel Analysis

## 6.1 Overview

Microsoft Excel was used to perform additional analysis of the Olist E-Commerce dataset through Pivot Tables, KPI summaries, and an interactive dashboard.

The Excel workbook contains sales, customer, product, delivery, and review-related analysis.

## 6.2 Tools Used

- Microsoft Excel
- Pivot Tables
- Excel Charts
- Data Summarization

## 6.3 Workbook Structure

The Excel workbook contains 14 worksheets:

| Sheet Name | Purpose |
|---|---|
| KPI_Summary | Overall business KPI summary |
| Sales_Pivot | Year-wise sales analysis |
| Monthly_Sales_Pivot | Monthly sales analysis |
| State_Sales_Pivot | State-wise sales analysis |
| Sales_Data | Sales-related dataset |
| Customer_Pivot | Customer analysis |
| Product_Pivot | Product category analysis |
| Category_Count_Pivot | Category-wise items sold |
| Avg_Price_Pivot | Average product price by category |
| Customer_Product | Customer and product analysis data |
| Delivery_Status_Pivot | Order status and review analysis |
| Delivery_Reviews | Delivery and review dataset |
| Delivery_Average_Pivot | Delivery time and delay analysis |
| Dashboard | Final Excel dashboard |

## 6.4 KPI Summary

The KPI Summary worksheet contains the following metrics:

| KPI | Value |
|---|---:|
| Total Orders | 99,441 |
| Delivered Orders | 96,478 |
| Canceled Orders | 625 |
| Unique Customers | 96,096 |
| Total Products | 32,951 |
| Total Sellers | 3,095 |
| Total Reviews | 99,224 |
| Average Review Score | 4.09 |

## 6.5 Sales Analysis

Pivot Tables were used to analyze yearly and monthly sales performance.

The yearly sales results were:

| Year | Total Sales |
|---|---:|
| 2016 | R$ 53,794.32 |
| 2017 | R$ 7,090,569.24 |
| 2018 | R$ 8,593,303.96 |

Additional sales analysis included:

- Product revenue.
- Freight value.
- Total sales including freight.
- Monthly sales trends.
- State-wise revenue.
- Order counts by state.

The workbook records total sales of approximately R$ 15.74 million.

## 6.6 Customer Analysis

Customer-related analysis included:

- Customer distribution by state.
- Distinct customer counts.
- One-time and repeat customer analysis.
- Customer percentage distribution.

The workbook includes customer analysis through the `Customer_Pivot` worksheet.

## 6.7 Product Analysis

Product analysis was performed using Pivot Tables to identify:

- Revenue by product category.
- Number of items sold by category.
- Average product price by category.
- Highest revenue-generating product categories.

The `Product_Pivot`, `Category_Count_Pivot`, and `Avg_Price_Pivot` worksheets contain these analyses.

## 6.8 Delivery and Review Analysis

Delivery and customer review analysis included:

- Order status distribution.
- Average review score by order status.
- Average actual delivery days.
- Average delay days.
- Delivery-related review analysis.

The `Delivery_Status_Pivot` and `Delivery_Average_Pivot` worksheets were used for these analyses.

## 6.9 Excel Dashboard

The `Dashboard` worksheet presents an overall view of business performance.

It includes four KPI metrics:

- Total Orders.
- Unique Customers.
- Total Revenue.
- Average Review Score.

The dashboard brings together key areas of the project:

- Sales.
- Customers.
- Products.
- Delivery and Reviews.

## 6.10 Outcome

The Excel phase transformed summarized business data into Pivot Tables, KPI summaries, and a dashboard.

These outputs provided an additional reporting layer before the Power BI dashboard development.
