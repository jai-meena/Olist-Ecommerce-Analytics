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

customers = pd.read_csv(
    data_folder / "olist_customers_dataset.csv"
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
# 4. ORDER STATUS ANALYSIS
# ==========================================

status_analysis = orders.groupby(
    "order_status"
).agg(
    total_orders=("order_id", "nunique")
).reset_index()

status_analysis = status_analysis.sort_values(
    by="total_orders",
    ascending=False
)

total_orders = orders["order_id"].nunique()

print("\n========== ORDER STATUS ANALYSIS ==========\n")

print(status_analysis.to_string(index=False))

print(f"\nTotal Orders: {total_orders:,}")


# ==========================================
# 5. FILTER DELIVERED ORDERS
# ==========================================

delivered_orders = orders[
    orders["order_status"] == "delivered"
].copy()


# ==========================================
# 6. CALCULATE DELIVERY TIME
# ==========================================

delivered_orders["actual_delivery_days"] = (
    delivered_orders["order_delivered_customer_date"]
    - delivered_orders["order_purchase_timestamp"]
).dt.total_seconds() / 86400


# ==========================================
# 7. CALCULATE ESTIMATED DELIVERY TIME
# ==========================================

delivered_orders["estimated_delivery_days"] = (
    delivered_orders["order_estimated_delivery_date"]
    - delivered_orders["order_purchase_timestamp"]
).dt.total_seconds() / 86400


# ==========================================
# 8. CALCULATE DELIVERY DELAY
# ==========================================

delivered_orders["delivery_delay_days"] = (
    delivered_orders["order_delivered_customer_date"]
    - delivered_orders["order_estimated_delivery_date"]
).dt.total_seconds() / 86400


# ==========================================
# 9. IDENTIFY LATE AND ON-TIME DELIVERIES
# ==========================================

valid_delivery_dates = delivered_orders.dropna(
    subset=[
        "order_delivered_customer_date",
        "order_estimated_delivery_date"
    ]
).copy()

late_deliveries = valid_delivery_dates[
    valid_delivery_dates["delivery_delay_days"] > 0
]

on_time_deliveries = valid_delivery_dates[
    valid_delivery_dates["delivery_delay_days"] <= 0
]

total_valid_deliveries = len(valid_delivery_dates)

late_count = len(late_deliveries)

on_time_count = len(on_time_deliveries)

late_percentage = (
    late_count / total_valid_deliveries * 100
    if total_valid_deliveries > 0 else 0
)

on_time_percentage = (
    on_time_count / total_valid_deliveries * 100
    if total_valid_deliveries > 0 else 0
)


# ==========================================
# 10. OVERALL DELIVERY PERFORMANCE
# ==========================================

average_delivery_days = (
    valid_delivery_dates["actual_delivery_days"].mean()
)

average_estimated_days = (
    valid_delivery_dates["estimated_delivery_days"].mean()
)

average_delay_days = (
    valid_delivery_dates["delivery_delay_days"].mean()
)


print("\n========== OVERALL DELIVERY PERFORMANCE ==========\n")

print(f"Total Delivered Orders: {len(delivered_orders):,}")

print(f"Valid Delivery Records: {total_valid_deliveries:,}")

print(f"Late Deliveries: {late_count:,}")

print(f"On-Time / Early Deliveries: {on_time_count:,}")

print(f"Late Delivery Percentage: {late_percentage:.2f}%")

print(f"On-Time / Early Delivery Percentage: {on_time_percentage:.2f}%")

print(f"Average Actual Delivery Days: {average_delivery_days:.2f}")

print(f"Average Estimated Delivery Days: {average_estimated_days:.2f}")

print(f"Average Delivery Delay Days: {average_delay_days:.2f}")


# ==========================================
# 11. STATE-WISE DELIVERY PERFORMANCE
# ==========================================

customer_data = customers[
    ["customer_id", "customer_state"]
]

state_delivery = delivered_orders.merge(
    customer_data,
    on="customer_id",
    how="left"
)

state_delivery = state_delivery.dropna(
    subset=[
        "order_delivered_customer_date",
        "order_estimated_delivery_date",
        "customer_state"
    ]
).copy()

state_delivery["is_late"] = (
    state_delivery["delivery_delay_days"] > 0
)

state_analysis = state_delivery.groupby(
    "customer_state"
).agg(
    total_delivered_orders=("order_id", "nunique"),
    average_delivery_days=("actual_delivery_days", "mean"),
    late_deliveries=("is_late", "sum")
).reset_index()

state_analysis["late_delivery_percentage"] = (
    state_analysis["late_deliveries"]
    / state_analysis["total_delivered_orders"]
    * 100
)

state_analysis = state_analysis.sort_values(
    by="total_delivered_orders",
    ascending=False
)

state_analysis["average_delivery_days"] = (
    state_analysis["average_delivery_days"].round(2)
)

state_analysis["late_delivery_percentage"] = (
    state_analysis["late_delivery_percentage"].round(2)
)


print("\n========== TOP 10 STATES BY DELIVERED ORDERS ==========\n")

print(
    state_analysis.head(10).to_string(index=False)
)


# ==========================================
# 12. SAVE REPORTS
# ==========================================

status_analysis.to_csv(
    data_folder / "order_status_analysis.csv",
    index=False
)

valid_delivery_dates.to_csv(
    data_folder / "delivery_performance_analysis.csv",
    index=False
)

state_analysis.to_csv(
    data_folder / "state_delivery_performance.csv",
    index=False
)


print("\nDelivery performance analysis completed successfully!")

print("Reports saved:")
print("1. order_status_analysis.csv")
print("2. delivery_performance_analysis.csv")
print("3. state_delivery_performance.csv")
