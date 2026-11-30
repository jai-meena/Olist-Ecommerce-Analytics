
# 7. Power BI Analysis

## 7.1 Overview

Microsoft Power BI was used to create interactive dashboards for analyzing the Olist E-Commerce business.

The report contains five dashboard pages covering overall business performance, sales, customers, products, delivery, and customer reviews.

## 7.2 Tools Used

- Microsoft Power BI Desktop
- Power Query
- DAX (Data Analysis Expressions)
- SQL Server data source

## 7.3 Data Model

The Power BI report uses the Olist SQL Server database.

The data model includes relationships between:

- Customers and Orders
- Orders and Order Items
- Orders and Payments
- Orders and Reviews
- Products and Order Items
- Sellers and Order Items
- Product Category Translation and Products

The Geolocation table is kept separate because of repeated ZIP code prefixes.

## 7.4 Dashboard Pages

The report contains five interactive dashboard pages.

### 1. Executive Overview

**Purpose:** Present an overall view of business performance.

**KPI Cards:**
- Total Orders
- Unique Customers
- Net Revenue
- Average Review Score

**Visualizations:**
- Monthly Net Revenue Trend
- Top 10 Product Categories by Revenue
- Orders by Order Status
- Monthly Average Delivery Time

**Slicers:**
- Year
- Month
- Order Status

**Key Insights:**
- 2018 generated the highest net revenue at approximately R$8.59 million.
- April 2018 recorded the highest monthly net revenue of approximately R$1.16 million.
- 96,478 orders were delivered, representing 97.02% of all orders.
- Net revenue increased by approximately 21.2% in 2018 compared with 2017.

### 2. Sales Analysis

**Purpose:** Analyze revenue, order volume, and sales trends.

**KPI Cards:**
- Total Net Revenue: R$15,737,667.52
- Total Orders: 99,441
- Average Order Value: Approximately R$159.25
- Product Revenue: R$13,496,408.43

**Visualizations:**
- Monthly Revenue Trend
- Year-wise Revenue
- Top 5 States by Revenue
- Orders by Order Status

**Slicers:**
- Year
- Month
- Order Status

**Key Insights:**
- 2018 generated the highest net revenue at approximately R$8.59 million.
- São Paulo (SP) leads the top five states in net revenue.
- Monthly net revenue peaked during 2018.
- Average Order Value was approximately R$159.25.

### 3. Customer Analysis

**Purpose:** Understand customer distribution, retention, and purchase behaviour.

**KPI Cards:**
- Unique Customers: 96,096
- One-time Customers: 93,099
- Repeat Customers: 2,997

**Visualizations:**
- Customer Distribution by State
- Top 10 Cities by Customers
- One-time vs Repeat Customers
- Customer Payment Preferences

**Slicers:**
- State
- Year

**Key Insights:**
- 93,099 customers (96.88%) made only one purchase.
- 2,997 customers (3.12%) made repeat purchases.
- São Paulo (SP) has the highest customer count among states.
- Payment preference distribution is presented across payment methods.

### 4. Product Analysis

**Purpose:** Evaluate product category performance, pricing, and sales volume.

**KPI Cards:**
- Total Products: 32,951
- Product Revenue: R$13,496,408.43
- Average Sold Product Price: R$120.39

**Visualizations:**
- Top 10 Product Categories by Revenue
- Top 10 Product Categories by Quantity Sold
- Category Price vs Quantity Analysis
- Category-wise Revenue Contribution

**Slicers:**
- Product Category
- Year

**Key Insights:**
- Total product revenue was approximately R$13.49 million.
- Average sold product price was R$120.39.
- Category analysis highlights leading contributors to product revenue and sales volume.
- High-performing categories can be prioritized for business opportunities.

### 5. Delivery & Reviews

**Purpose:** Analyze delivery performance and its relationship with customer satisfaction.

**KPI Cards:**
- Average Delivery Days: 12.50
- On-Time Delivery: Approximately 91.89%
- Late Delivery: Approximately 8.11%
- Average Review Score: 4.09 out of 5

**Visualizations:**
- Average Delivery Time by State (Map)
- On-Time vs Late Deliveries by State
- Customer Review Score Distribution
- Average Delivery Time by Review Score

**Slicers:**
- Year
- Order Status

**Key Insights:**
- Average delivery time was 12.50 days.
- Average customer review score was 4.09 out of 5.
- Orders with a 1-star review had an average delivery time of 21.2 days.
- Orders with a 5-star review had an average delivery time of 10.6 days.
- Approximately 91.89% of valid delivered orders arrived on or before the estimated delivery date.
- Approximately 8.11% of valid delivered orders arrived late.

## 7.5 DAX Measures

DAX measures were created to calculate important business metrics, including:

- Net Revenue
- Product Revenue
- Orders KPI
- Unique Customers KPI
- Average Order Value
- Average Review Score
- Average Delivery Days
- One-time Customers
- Repeat Customers
- On-Time Delivery Percentage
- Late Delivery Percentage

Additional calculations were used for customer type distribution and delivery performance by review score.

## 7.6 Interactive Features

The Power BI report includes slicers that allow users to filter dashboard results.

Depending on the dashboard page, users can filter data by:

- Year
- Month
- Order Status
- State
- Product Category

## 7.7 Outcome

The Power BI phase transformed the analyzed Olist data into five interactive dashboards.

The dashboards provide a visual view of sales performance, customer behaviour, product categories, delivery operations, and customer satisfaction.

The final report supports business performance monitoring and data-driven decision-making.
