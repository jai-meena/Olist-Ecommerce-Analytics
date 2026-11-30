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
# 3. EXCLUDE CANCELLED AND UNAVAILABLE ORDERS
# ==========================================

valid_orders = orders[
    ~orders["order_status"].isin(["canceled", "unavailable"])
].copy()


# ==========================================
# 4. MERGE ORDERS WITH CUSTOMER DATA
# ==========================================

customer_orders = valid_orders.merge(
    customers[
        [
            "customer_id",
            "customer_unique_id",
            "customer_state"
        ]
    ],
    on="customer_id",
    how="left"
)


# ==========================================
# 5. CUSTOMER-WISE ORDER ANALYSIS
# ==========================================

customer_analysis = customer_orders.groupby(
    "customer_unique_id"
).agg(
    total_orders=("order_id", "nunique")
).reset_index()


# ==========================================
# 6. IDENTIFY ONE-TIME AND REPEAT CUSTOMERS
# ==========================================

total_customers = customer_analysis["customer_unique_id"].nunique()

one_time_customers = (
    customer_analysis["total_orders"] == 1
).sum()

repeat_customers = (
    customer_analysis["total_orders"] > 1
).sum()

repeat_customer_percentage = (
    repeat_customers / total_customers * 100
)

one_time_customer_percentage = (
    one_time_customers / total_customers * 100
)


# ==========================================
# 7. OVERALL CUSTOMER SUMMARY
# ==========================================

print("\n========== OVERALL CUSTOMER ANALYSIS ==========\n")

print(f"Total Unique Customers: {total_customers:,}")

print(f"One-Time Customers: {one_time_customers:,}")

print(f"Repeat Customers: {repeat_customers:,}")

print(
    f"One-Time Customer Percentage: "
    f"{one_time_customer_percentage:.2f}%"
)

print(
    f"Repeat Customer Percentage: "
    f"{repeat_customer_percentage:.2f}%"
)

print(
    f"Average Orders Per Customer: "
    f"{customer_analysis['total_orders'].mean():.2f}"
)


# ==========================================
# 8. TOP 10 STATES BY CUSTOMER COUNT
# ==========================================

state_analysis = customer_orders.groupby(
    "customer_state"
).agg(
    total_customers=("customer_unique_id", "nunique"),
    total_orders=("order_id", "nunique")
).reset_index()


state_analysis = state_analysis.sort_values(
    by="total_customers",
    ascending=False
)


print("\n========== TOP 10 STATES BY CUSTOMERS ==========\n")

print(
    state_analysis.head(10).to_string(index=False)
)


# ==========================================
# 9. TOP 10 REPEAT CUSTOMERS BY ORDER COUNT
# ==========================================

top_customers = customer_analysis.sort_values(
    by="total_orders",
    ascending=False
)


print("\n========== TOP 10 CUSTOMERS BY ORDER COUNT ==========\n")

print(
    top_customers.head(10).to_string(index=False)
)


# ==========================================
# 10. SAVE CUSTOMER ANALYSIS REPORTS
# ==========================================

customer_analysis.to_csv(
    data_folder / "customer_analysis.csv",
    index=False
)

state_analysis.to_csv(
    data_folder / "customer_state_analysis.csv",
    index=False
)


print("\nCustomer analysis completed successfully!")

print("Reports saved:")
print("1. customer_analysis.csv")
print("2. customer_state_analysis.csv")