import pandas as pd
from pathlib import Path


# ==========================================
# 1. PROJECT AND DATA FOLDER PATHS
# ==========================================

project_folder = Path(__file__).resolve().parent.parent

data_folder = project_folder / "Data" / "Processed dataset"


# ==========================================
# 2. LOAD DATASETS
# ==========================================

orders = pd.read_csv(
    data_folder / "olist_orders_dataset.csv"
)

order_items = pd.read_csv(
    data_folder / "olist_order_items_dataset.csv"
)

sellers = pd.read_csv(
    data_folder / "olist_sellers_dataset.csv"
)


# ==========================================
# 3. CONVERT DATE COLUMNS
# ==========================================

date_columns = [
    "order_purchase_timestamp",
    "order_delivered_customer_date",
    "order_estimated_delivery_date"
]

for column in date_columns:
    orders[column] = pd.to_datetime(
        orders[column],
        errors="coerce"
    )


# ==========================================
# 4. FILTER VALID ORDERS
# ==========================================

valid_orders = orders[
    ~orders["order_status"].isin(["canceled", "unavailable"])
].copy()


# ==========================================
# 5. MERGE ORDER ITEMS WITH VALID ORDERS
# ==========================================

seller_data = order_items.merge(
    valid_orders,
    on="order_id",
    how="inner"
)


# ==========================================
# 6. OVERALL SELLER SUMMARY
# ==========================================

active_sellers = seller_data["seller_id"].nunique()

total_sellers = sellers["seller_id"].nunique()

print("\n========== OVERALL SELLER SUMMARY ==========\n")

print(f"Total Registered Sellers: {total_sellers:,}")

print(f"Active Sellers: {active_sellers:,}")


# ==========================================
# 7. SELLER REVENUE AND ORDER ANALYSIS
# ==========================================

seller_analysis = seller_data.groupby(
    "seller_id"
).agg(
    total_revenue=("price", "sum"),
    total_items_sold=("order_item_id", "count"),
    unique_orders=("order_id", "nunique")
).reset_index()


seller_analysis["average_order_value"] = (
    seller_analysis["total_revenue"]
    / seller_analysis["unique_orders"]
)


# ==========================================
# 8. CALCULATE SELLER REVENUE CONTRIBUTION
# ==========================================

total_seller_revenue = seller_analysis["total_revenue"].sum()

seller_analysis["revenue_contribution_percentage"] = (
    seller_analysis["total_revenue"]
    / total_seller_revenue
    * 100
)


# ==========================================
# 9. ROUND NUMERIC VALUES
# ==========================================

numeric_columns = [
    "total_revenue",
    "average_order_value",
    "revenue_contribution_percentage"
]

seller_analysis[numeric_columns] = (
    seller_analysis[numeric_columns].round(2)
)


# ==========================================
# 10. TOP 10 SELLERS BY REVENUE
# ==========================================

top_sellers_revenue = seller_analysis.sort_values(
    by="total_revenue",
    ascending=False
)


print("\n========== TOP 10 SELLERS BY REVENUE ==========\n")

print(
    top_sellers_revenue.head(10).to_string(index=False)
)


# ==========================================
# 11. TOP 10 SELLERS BY ORDERS
# ==========================================

top_sellers_orders = seller_analysis.sort_values(
    by="unique_orders",
    ascending=False
)


print("\n========== TOP 10 SELLERS BY ORDERS ==========\n")

print(
    top_sellers_orders.head(10).to_string(index=False)
)


# ==========================================
# 12. SELLER-WISE DELIVERY PERFORMANCE
# ==========================================

delivered_orders = orders[
    orders["order_status"] == "delivered"
].copy()


# Keep only orders with valid delivery dates

delivered_orders = delivered_orders.dropna(
    subset=[
        "order_purchase_timestamp",
        "order_delivered_customer_date",
        "order_estimated_delivery_date"
    ]
).copy()


# Calculate actual delivery time

delivered_orders["actual_delivery_days"] = (
    delivered_orders["order_delivered_customer_date"]
    - delivered_orders["order_purchase_timestamp"]
).dt.total_seconds() / 86400


# Identify late deliveries

delivered_orders["is_late"] = (
    delivered_orders["order_delivered_customer_date"]
    > delivered_orders["order_estimated_delivery_date"]
)


# Connect delivered orders with their sellers

seller_delivery = order_items[
    ["order_id", "seller_id"]
].drop_duplicates().merge(
    delivered_orders[
        [
            "order_id",
            "actual_delivery_days",
            "is_late"
        ]
    ],
    on="order_id",
    how="inner"
)


# Calculate seller-wise delivery performance

seller_delivery_analysis = seller_delivery.groupby(
    "seller_id"
).agg(
    delivered_orders=("order_id", "nunique"),
    average_delivery_days=("actual_delivery_days", "mean"),
    late_deliveries=("is_late", "sum")
).reset_index()


seller_delivery_analysis["late_delivery_percentage"] = (
    seller_delivery_analysis["late_deliveries"]
    / seller_delivery_analysis["delivered_orders"]
    * 100
)


seller_delivery_analysis[
    ["average_delivery_days", "late_delivery_percentage"]
] = seller_delivery_analysis[
    ["average_delivery_days", "late_delivery_percentage"]
].round(2)


# ==========================================
# 13. MERGE SELLER REVENUE WITH DELIVERY DATA
# ==========================================

complete_seller_analysis = seller_analysis.merge(
    seller_delivery_analysis,
    on="seller_id",
    how="left"
)


# ==========================================
# 14. DISPLAY TOP 10 SELLERS BY DELIVERED ORDERS
# ==========================================

top_sellers_delivery = complete_seller_analysis.sort_values(
    by="delivered_orders",
    ascending=False
)


print("\n========== TOP 10 SELLERS BY DELIVERED ORDERS ==========\n")

print(
    top_sellers_delivery.head(10).to_string(index=False)
)


# ==========================================
# 15. SAVE REPORTS
# ==========================================

seller_analysis.to_csv(
    data_folder / "seller_performance_analysis.csv",
    index=False
)

seller_delivery_analysis.to_csv(
    data_folder / "seller_delivery_analysis.csv",
    index=False
)

complete_seller_analysis.to_csv(
    data_folder / "complete_seller_analysis.csv",
    index=False
)


print("\nSeller performance analysis completed successfully!")

print("Reports saved:")
print("1. seller_performance_analysis.csv")
print("2. seller_delivery_analysis.csv")
print("3. complete_seller_analysis.csv")