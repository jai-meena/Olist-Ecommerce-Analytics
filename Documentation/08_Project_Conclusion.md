
# 8. Project Conclusion

## 8.1 Project Summary

The Olist E-Commerce Analytics project focused on analyzing Brazilian e-commerce business data to understand sales performance, customer behaviour, product category performance, seller activity, payment patterns, delivery operations, and customer satisfaction.

The project used Python, SQL Server, Microsoft Excel, and Power BI to transform raw datasets into structured analysis, business insights, and interactive dashboards.

## 8.2 Key Business Findings

The Python EDA final business insights identified the following findings:

### Sales Performance

- The analysis recorded 98,207 valid orders after excluding canceled and unavailable orders.
- Product revenue from valid orders was R$13,494,400.74.
- Average product revenue per valid order was R$137.41.
- November 2017 recorded the highest monthly product revenue at R$1,003,862.14.

### Product Performance

- Health & Beauty was the highest revenue-generating category, with R$1,255,695.13 in product revenue.
- Bed Bath Table recorded the highest quantity sold, with 11,097 items.

### Customer Behaviour

- The Python final summary identified 94,990 unique customers.
- The repeat customer percentage was 3.04%.
- São Paulo (SP) had the highest number of unique customers, with 39,749.

### Delivery Performance

- 91.89% of valid delivered orders arrived on time or early.
- 8.11% of valid delivered orders arrived late.
- Average actual delivery time was 12.56 days in the Python final summary.

### Payment Analysis

- Total recorded payment value was R$16,008,872.12.
- Credit cards accounted for 78.34% of total payment value.

### Seller Performance

- 3,053 out of 3,095 registered sellers appeared in valid order records.
- The highest revenue-generating seller recorded R$229,237.63 in product revenue.

### Customer Satisfaction

- The average customer review score was 4.09 out of 5.
- 77.07% of review records received 4 or 5 stars.
- Late-delivered orders had an average review score of 2.57.
- Orders delivered on time or early had an average review score of 4.29.

The analysis indicates an association between delivery performance and customer review scores. It does not establish that delivery delays are the only cause of lower ratings.

## 8.3 Key Business Recommendations

Based on the analysis, the following recommendations can help improve business performance:

1. **Improve Customer Retention:** Explore loyalty programs, targeted campaigns, and repeat-purchase incentives to encourage customers to return.

2. **Monitor Delivery Performance:** Investigate late deliveries and identify states or logistics operations that require improvement.

3. **Focus on High-Performing Categories:** Monitor demand and inventory for categories generating high revenue and sales volume.

4. **Improve Customer Satisfaction:** Analyze negative reviews and identify service issues that may affect customer experience.

5. **Monitor Payment Trends:** Track payment method distribution and payment value to understand customer payment preferences.

6. **Evaluate Seller Performance:** Monitor seller activity, revenue contribution, and delivery performance to identify improvement opportunities.

7. **Track Sales Trends:** Monitor monthly and yearly revenue to identify changes in business performance and support planning.

## 8.4 Project Deliverables

The project produced the following deliverables:

- Python data profiling, cleaning, and exploratory analysis.
- Processed datasets and data quality reports.
- SQL database setup, validation, and business analysis scripts.
- Excel Pivot Tables, KPI summary, and dashboard.
- Five interactive Power BI dashboard pages:
  - Executive Overview
  - Sales Analysis
  - Customer Analysis
  - Product Analysis
  - Delivery & Reviews
- Project documentation.

## 8.5 Project Limitations

- The analysis is based on historical Olist e-commerce data.
- The dataset does not contain complete business costs or expenses, so actual profit cannot be calculated.
- Customer and seller identifiers are anonymized.
- Some datasets contain missing values and incomplete date coverage.
- Review scores represent submitted reviews and may not represent every customer.
- Relationships identified in the analysis do not necessarily prove cause and effect.

## 8.6 Metric Scope and Consistency

Different project stages use different metric definitions and filters.

For example:

- Python final EDA reports product revenue from valid orders, excluding canceled and unavailable orders.
- The Power BI Net Revenue KPI includes product price and freight value while excluding canceled orders.
- Customer counts and average delivery time can differ depending on the filters and calculation logic used.

Therefore, results from different stages should be interpreted according to their respective definitions rather than treated as identical figures.

## 8.7 Final Conclusion

This project provided practical experience in the end-to-end data analytics workflow, from raw data profiling and cleaning to SQL-based analysis, Excel reporting, and interactive Power BI dashboards.

The analysis identified important patterns in sales, customer retention, product performance, payments, seller activity, delivery operations, and customer satisfaction.

The final dashboards and documentation present these findings in a structured way and demonstrate how data analytics can support business understanding and data-driven decision-making.
