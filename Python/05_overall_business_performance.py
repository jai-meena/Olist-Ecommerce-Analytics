import pandas as pd
from pathlib import Path

# 1. Set project folder
project_folder = Path(__file__).resolve().parent.parent
data_folder = project_folder / "Data" / "Processed dataset"

# 2. Load datasets
orders = pd.read_csv(data_folder / "olist_orders_dataset.csv")
order_items = pd.read_csv(data_folder / "olist_order_items_dataset.csv")
customers = pd.read_csv(data_folder / "olist_customers_dataset.csv")

# 3. Exclude cancelled and unavailable orders
valid_orders = orders[
    ~orders["order_status"].isin(["canceled", "unavailable"])
].copy()

# 4. Calculate total orders
total_orders = valid_orders["order_id"].nunique()

# 5. Filter order items
valid_items = order_items[
    order_items["order_id"].isin(valid_orders["order_id"])
].copy()

# 6. Calculate total product revenue
total_revenue = valid_items["price"].sum()

# 7. Calculate unique customers
unique_customers = valid_orders["customer_id"].nunique()

# 8. Calculate average order value
average_order_value = (
    total_revenue / total_orders if total_orders > 0 else 0
)

# 9. Display results
print("\n========== OVERALL BUSINESS PERFORMANCE ==========\n")

print(f"Total Orders: {total_orders:,}")
print(f"Total Product Revenue: R$ {total_revenue:,.2f}")
print(f"Unique Customers: {unique_customers:,}")
print(f"Average Order Value: R$ {average_order_value:,.2f}")

# 10. Create summary report
summary = pd.DataFrame({
    "Metric": [
        "Total Orders",
        "Total Product Revenue",
        "Unique Customers",
        "Average Order Value"
    ],
    "Value": [
        total_orders,
        round(total_revenue, 2),
        unique_customers,
        round(average_order_value, 2)
    ]
})

# 11. Save report
summary.to_csv(
    data_folder / "overall_business_performance.csv",
    index=False
)

print("\nAnalysis completed successfully!")
print("Report saved: overall_business_performance.csv")
