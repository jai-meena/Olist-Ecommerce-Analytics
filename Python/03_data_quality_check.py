import pandas as pd
from pathlib import Path

# Project location
project_folder = Path(__file__).resolve().parent.parent

data_folder = project_folder / "Data" / "Processed dataset"

# Load datasets
orders = pd.read_csv(data_folder / "olist_orders_dataset.csv")
items = pd.read_csv(data_folder / "olist_order_items_dataset.csv")
payments = pd.read_csv(data_folder / "olist_order_payments_dataset.csv")

results = []


# Function to store results
def add_result(name, checked, issues, interpretation):

    percentage = (issues / checked * 100) if checked else 0

    results.append({
        "Check": name,
        "Records_Checked": checked,
        "Issues_Found": issues,
        "Issue_Percentage": round(percentage, 2),
        "Interpretation": interpretation
    })


# ---------------------------------
# 1. DATE VALIDATION
# ---------------------------------

date_columns = [
    "order_purchase_timestamp",
    "order_approved_at",
    "order_delivered_carrier_date",
    "order_delivered_customer_date"
]

for column in date_columns:
    orders[column] = pd.to_datetime(
        orders[column], errors="coerce"
    )

date_pairs = [
    ("order_purchase_timestamp", "order_approved_at"),
    ("order_approved_at", "order_delivered_carrier_date"),
    ("order_delivered_carrier_date", "order_delivered_customer_date")
]

for first, second in date_pairs:

    valid = orders[first].notna() & orders[second].notna()

    issues = (
        valid & (orders[first] > orders[second])
    ).sum()

    add_result(
        f"{first} after {second}",
        int(valid.sum()),
        int(issues),
        "Check whether the date sequence is logical."
    )


# ---------------------------------
# 2. PRICE VALIDATION
# ---------------------------------

for column, dataset, name in [
    ("price", items, "Product Price"),
    ("freight_value", items, "Freight Value"),
    ("payment_value", payments, "Payment Value")
]:

    issues = (dataset[column] < 0).sum()

    add_result(
        f"Negative {name}",
        len(dataset),
        int(issues),
        "Negative values need investigation."
    )


# ---------------------------------
# 3. ID VALIDATION
# ---------------------------------       

unique_checks = [
    (orders, ["order_id"], "Orders"),
    (items, ["order_id", "order_item_id"], "Order Items"),
]

for dataset, columns, name in unique_checks:

    issues = dataset.duplicated(subset=columns).sum()

    add_result(
        f"Duplicate key in {name}",
        len(dataset),
        int(issues),
        "Duplicate keys need investigation."
    )


# ---------------------------------
# 4. DISPLAY RESULTS
# ---------------------------------

report = pd.DataFrame(results)

print("\n========== DATA QUALITY REPORT ==========\n")

print(report.to_string(index=False))


# ---------------------------------
# 5. SAVE REPORT
# ---------------------------------

output_file = data_folder / "data_quality_report.csv"

report.to_csv(output_file, index=False)

print("\nData Quality Check Completed!")
print("Report saved at:", output_file)