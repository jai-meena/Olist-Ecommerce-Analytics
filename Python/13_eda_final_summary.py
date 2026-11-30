import pandas as pd
from pathlib import Path

# ==========================================
# 1. PROJECT PATH
# ==========================================

project_folder = Path(__file__).resolve().parent.parent

output_folder = project_folder / "Data" / "Processed dataset"

# ==========================================
# 2. FINAL BUSINESS INSIGHTS
# ==========================================

insights = [

    # OVERALL BUSINESS PERFORMANCE

    {
        "analysis_area": "Overall Business Performance",
        "key_metric": "Total Valid Orders",
        "result": "98,207",
        "business_insight": "The business recorded 98,207 valid orders after excluding canceled and unavailable orders.",
        "business_recommendation": "Monitor order volume regularly to understand overall business performance.",
        "limitation": "Canceled and unavailable orders are excluded."
    },

    {
        "analysis_area": "Overall Business Performance",
        "key_metric": "Total Product Revenue",
        "result": "R$ 13,494,400.74",
        "business_insight": "Total product revenue from valid orders was approximately R$ 13.49 million.",
        "business_recommendation": "Monitor revenue trends and identify the major revenue-generating categories.",
        "limitation": "Revenue is calculated using product price only. Freight and business expenses are excluded."
    },

    {
        "analysis_area": "Overall Business Performance",
        "key_metric": "Average Order Value",
        "result": "R$ 137.41",
        "business_insight": "The average product revenue per valid order was R$ 137.41.",
        "business_recommendation": "Explore product bundles and cross-selling opportunities to increase order value.",
        "limitation": "Calculated using product revenue, excluding freight."
    },

    # MONTHLY REVENUE

    {
        "analysis_area": "Monthly Revenue",
        "key_metric": "Highest Revenue Month",
        "result": "November 2017 - R$ 1,003,862.14",
        "business_insight": "November 2017 recorded the highest monthly product revenue.",
        "business_recommendation": "Investigate seasonal demand and promotional activity during this period.",
        "limitation": "The dataset does not establish the reason behind the revenue peak."
    },

    {
        "analysis_area": "Monthly Revenue",
        "key_metric": "Lowest Revenue Month",
        "result": "December 2016 - R$ 10.90",
        "business_insight": "December 2016 recorded only one order and R$ 10.90 revenue.",
        "business_recommendation": "Consider the dataset coverage before comparing early months with full months.",
        "limitation": "Some months at the beginning and end of the dataset are incomplete."
    },

    # PRODUCT CATEGORY

    {
        "analysis_area": "Product Category",
        "key_metric": "Highest Revenue Category",
        "result": "Health & Beauty - R$ 1,255,695.13",
        "business_insight": "Health & Beauty generated the highest product revenue among categories.",
        "business_recommendation": "Study its product range and customer demand to identify opportunities.",
        "limitation": "Revenue represents product prices, not profit."
    },

    {
        "analysis_area": "Product Category",
        "key_metric": "Highest Items Sold Category",
        "result": "Bed Bath Table - 11,097 items",
        "business_insight": "Bed Bath Table had the highest number of items sold.",
        "business_recommendation": "Monitor inventory and demand for high-volume categories.",
        "limitation": "Items sold and revenue are different performance measures."
    },

    # CUSTOMER ANALYSIS

    {
        "analysis_area": "Customer Analysis",
        "key_metric": "Total Unique Customers",
        "result": "94,990",
        "business_insight": "The analysis identified 94,990 unique customers.",
        "business_recommendation": "Track customer acquisition and retention over time.",
        "limitation": "Customer identity is based on customer_unique_id."
    },

    {
        "analysis_area": "Customer Analysis",
        "key_metric": "Repeat Customer Percentage",
        "result": "3.04%",
        "business_insight": "Only 3.04% of identified customers placed more than one valid order.",
        "business_recommendation": "Investigate customer retention opportunities through loyalty programs and targeted campaigns.",
        "limitation": "This is the repeat-order rate within the available historical dataset."
    },

    {
        "analysis_area": "Customer Analysis",
        "key_metric": "Top Customer State",
        "result": "SP - 39,749 unique customers",
        "business_insight": "Sao Paulo had the highest number of customers among Brazilian states.",
        "business_recommendation": "Study regional demand and consider state-level marketing strategies.",
        "limitation": "The analysis uses customer state recorded in the dataset."
    },

    # DELIVERY PERFORMANCE

    {
        "analysis_area": "Delivery Performance",
        "key_metric": "On-Time or Early Delivery",
        "result": "91.89%",
        "business_insight": "91.89% of valid delivered orders arrived on or before the estimated delivery date.",
        "business_recommendation": "Maintain delivery performance and monitor late deliveries.",
        "limitation": "Calculated only for delivered orders with valid delivery and estimated dates."
    },

    {
        "analysis_area": "Delivery Performance",
        "key_metric": "Late Delivery",
        "result": "8.11%",
        "business_insight": "8.11% of valid delivered orders arrived after the estimated delivery date.",
        "business_recommendation": "Investigate logistics delays and regional delivery performance.",
        "limitation": "The dataset does not identify the exact cause of every delay."
    },

    {
        "analysis_area": "Delivery Performance",
        "key_metric": "Average Actual Delivery Time",
        "result": "12.56 days",
        "business_insight": "Average time from purchase to customer delivery was approximately 12.56 days.",
        "business_recommendation": "Compare actual delivery time with estimated delivery time.",
        "limitation": "Based on delivered orders with valid date records."
    },

    # PAYMENT ANALYSIS

    {
        "analysis_area": "Payment Analysis",
        "key_metric": "Total Payment Value",
        "result": "R$ 16,008,872.12",
        "business_insight": "The payment dataset recorded approximately R$ 16.01 million in payment value.",
        "business_recommendation": "Monitor payment trends and payment-method distribution.",
        "limitation": "Payment value is not the same as product revenue. Payment records can include multiple records per order."
    },

    {
        "analysis_area": "Payment Analysis",
        "key_metric": "Credit Card Payment Value Share",
        "result": "78.34%",
        "business_insight": "Credit cards accounted for 78.34% of total payment value.",
        "business_recommendation": "Monitor credit card payment performance and transaction behaviour.",
        "limitation": "Share is based on recorded payment value."
    },

    # SELLER PERFORMANCE

    {
        "analysis_area": "Seller Performance",
        "key_metric": "Active Sellers",
        "result": "3,053 out of 3,095",
        "business_insight": "3,053 registered sellers had products in valid orders.",
        "business_recommendation": "Monitor seller activity and identify inactive registered sellers.",
        "limitation": "Active means appearing in valid order records, not necessarily currently active."
    },

    {
        "analysis_area": "Seller Performance",
        "key_metric": "Highest Revenue Seller",
        "result": "R$ 229,237.63",
        "business_insight": "The highest revenue seller generated R$ 229,237.63 in product revenue.",
        "business_recommendation": "Study high-performing sellers and their product mix.",
        "limitation": "Seller IDs are anonymised. Revenue is not seller profit."
    },

    # CUSTOMER SATISFACTION

    {
        "analysis_area": "Customer Satisfaction",
        "key_metric": "Average Review Score",
        "result": "4.09 out of 5",
        "business_insight": "The overall average customer review score was 4.09.",
        "business_recommendation": "Monitor customer feedback to identify service improvement opportunities.",
        "limitation": "Review scores represent submitted reviews, not every customer."
    },

    {
        "analysis_area": "Customer Satisfaction",
        "key_metric": "Positive Reviews",
        "result": "77.07%",
        "business_insight": "77.07% of review records received 4 or 5 stars.",
        "business_recommendation": "Identify what contributes to positive customer experiences.",
        "limitation": "Positive is defined as a review score of 4 or 5."
    },

    {
        "analysis_area": "Customer Satisfaction",
        "key_metric": "Late Delivery Average Review Score",
        "result": "2.57 out of 5",
        "business_insight": "Late-delivered orders had a substantially lower average review score than on-time or early deliveries.",
        "business_recommendation": "Investigate late deliveries as a possible contributor to customer dissatisfaction.",
        "limitation": "This relationship does not prove that delivery delay is the only cause of low ratings."
    },

    {
        "analysis_area": "Customer Satisfaction",
        "key_metric": "On-Time or Early Delivery Average Review Score",
        "result": "4.29 out of 5",
        "business_insight": "Orders delivered on time or early had an average review score of 4.29.",
        "business_recommendation": "Maintain reliable delivery performance.",
        "limitation": "Based on reviewed orders with valid delivery dates."
    }
]

# ==========================================
# 3. CREATE DATAFRAME
# ==========================================

final_summary = pd.DataFrame(insights)

# ==========================================
# 4. SAVE FINAL REPORT
# ==========================================

output_file = output_folder / "eda_final_business_insights.csv"

final_summary.to_csv(output_file, index=False)

# ==========================================
# 5. DISPLAY RESULTS
# ==========================================

print("\n========== EDA FINAL BUSINESS INSIGHTS ==========\n")

for area, group in final_summary.groupby("analysis_area", sort=False):

    print(f"\n========== {area.upper()} ==========\n")

    for _, row in group.iterrows():

        print(f"Metric: {row['key_metric']}")
        print(f"Result: {row['result']}")
        print(f"Insight: {row['business_insight']}")
        print(f"Recommendation: {row['business_recommendation']}")
        print(f"Limitation: {row['limitation']}")
        print("-" * 70)

print("\n========== FINAL SUMMARY ==========")

print(f"Total Business Insights: {len(final_summary)}")
print(f"Analysis Areas: {final_summary['analysis_area'].nunique()}")

print("\nEDA Final Summary completed successfully!")
print(f"Report saved at: {output_file}")