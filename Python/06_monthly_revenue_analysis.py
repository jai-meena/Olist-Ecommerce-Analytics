import pandas as pd
from pathlib import Path


# ==========================================
# 1. SET PROJECT AND DATA FOLDER PATHS
# ==========================================

project_folder = Path(__file__).resolve().parent.parent

data_folder = project_folder / "Data" / "Processed dataset"


# ==========================================
# 2. LOAD DATASETS
# ==========================================

orders = pd.read_csv(data_folder / "olist_orders_dataset.csv")

order_items = pd.read_csv(data_folder / "olist_order_items_dataset.csv")


# ==========================================
# 3. CONVERT PURCHASE DATE INTO DATETIME
# ==========================================

orders["order_purchase_timestamp"] = pd.to_datetime(
    orders["order_purchase_timestamp"],
    errors="coerce"
)


# ==========================================
# 4. EXCLUDE CANCELLED AND UNAVAILABLE ORDERS
# ==========================================

valid_orders = orders[
    ~orders["order_status"].isin(["canceled", "unavailable"])
].copy()


# ==========================================
# 5. MERGE ORDERS AND ORDER ITEMS
# ==========================================

merged_data = valid_orders[
    ["order_id", "order_purchase_timestamp"]
].merge(
    order_items[["order_id", "price"]],
    on="order_id",
    how="inner"
)


# ==========================================
# 6. EXTRACT YEAR AND MONTH
# ==========================================

merged_data["year_month"] = (
    merged_data["order_purchase_timestamp"].dt.to_period("M")
)


# ==========================================
# 7. MONTHLY REVENUE ANALYSIS
# ==========================================

monthly_analysis = merged_data.groupby("year_month").agg(
    total_revenue=("price", "sum"),
    total_orders=("order_id", "nunique")
).reset_index()


# ==========================================
# 8. CALCULATE MONTHLY AVERAGE ORDER VALUE
# ==========================================

monthly_analysis["average_order_value"] = (
    monthly_analysis["total_revenue"]
    / monthly_analysis["total_orders"]
)


# Convert month into readable format
monthly_analysis["year_month"] = (
    monthly_analysis["year_month"].astype(str)
)


# Round values
monthly_analysis["total_revenue"] = (
    monthly_analysis["total_revenue"].round(2)
)

monthly_analysis["average_order_value"] = (
    monthly_analysis["average_order_value"].round(2)
)


# ==========================================
# 9. DISPLAY RESULTS
# ==========================================

print("\n========== MONTHLY REVENUE ANALYSIS ==========\n")

print(monthly_analysis.to_string(index=False))


# ==========================================
# 10. FIND HIGHEST AND LOWEST REVENUE MONTHS
# ==========================================

highest_month = monthly_analysis.loc[
    monthly_analysis["total_revenue"].idxmax()
]

lowest_month = monthly_analysis.loc[
    monthly_analysis["total_revenue"].idxmin()
]

print("\n========== REVENUE HIGHLIGHTS ==========\n")

print(
    "Highest Revenue Month:",
    highest_month["year_month"],
    "R$",
    highest_month["total_revenue"]
)

print(
    "Lowest Revenue Month:",
    lowest_month["year_month"],
    "R$",
    lowest_month["total_revenue"]
)


# ==========================================
# 11. SAVE REPORT
# ==========================================

monthly_analysis.to_csv(
    data_folder / "monthly_revenue_analysis.csv",
    index=False
)


print("\nMonthly revenue analysis completed!")

print("Report saved: monthly_revenue_analysis.csv")