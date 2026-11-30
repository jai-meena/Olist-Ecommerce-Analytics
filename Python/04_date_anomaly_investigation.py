import pandas as pd
from pathlib import Path

# 1. Project location
project_folder = Path(__file__).resolve().parent.parent

# 2. Dataset location
data_folder = project_folder / "Data" / "Processed dataset"

# 3. Read orders dataset
df = pd.read_csv(data_folder / "olist_orders_dataset.csv")

# 4. Convert date columns
date_columns = [
    "order_purchase_timestamp",
    "order_approved_at",
    "order_delivered_carrier_date",
    "order_delivered_customer_date"
]

for column in date_columns:
    df[column] = pd.to_datetime(df[column], errors="coerce")


# 5. Find date anomalies

# Approval date after carrier date
condition1 = (
    df["order_approved_at"].notna()
    & df["order_delivered_carrier_date"].notna()
    & (
        df["order_approved_at"]
        > df["order_delivered_carrier_date"]
    )
)

# Carrier date after customer delivery date
condition2 = (
    df["order_delivered_carrier_date"].notna()
    & df["order_delivered_customer_date"].notna()
    & (
        df["order_delivered_carrier_date"]
        > df["order_delivered_customer_date"]
    )
)


# 6. Keep only affected orders
anomalies = df.loc[condition1 | condition2].copy()

# Create anomaly flags
anomalies["approval_after_carrier"] = condition1.loc[anomalies.index]

anomalies["carrier_after_delivery"] = condition2.loc[anomalies.index]


# 7. Calculate time differences in hours

anomalies["approval_carrier_difference_hours"] = (
    anomalies["order_approved_at"]
    - anomalies["order_delivered_carrier_date"]
).dt.total_seconds() / 3600

anomalies["carrier_delivery_difference_hours"] = (
    anomalies["order_delivered_carrier_date"]
    - anomalies["order_delivered_customer_date"]
).dt.total_seconds() / 3600


# 8. Select important columns

report = anomalies[
    [
        "order_id",
        "order_status",
        "order_purchase_timestamp",
        "order_approved_at",
        "order_delivered_carrier_date",
        "order_delivered_customer_date",
        "approval_after_carrier",
        "carrier_after_delivery",
        "approval_carrier_difference_hours",
        "carrier_delivery_difference_hours"
    ]
].copy()

# Round differences
report["approval_carrier_difference_hours"] = (
    report["approval_carrier_difference_hours"].round(2)
)

report["carrier_delivery_difference_hours"] = (
    report["carrier_delivery_difference_hours"].round(2)
)


# 9. Summary by order status

summary = anomalies.groupby("order_status").agg(
    total_affected_orders=("order_id", "nunique"),
    approval_after_carrier=("approval_after_carrier", "sum"),
    carrier_after_delivery=("carrier_after_delivery", "sum")
).reset_index()


# 10. Display results

print("\n========== DATE ANOMALY SUMMARY ==========\n")

print("Approval after carrier:", condition1.sum())
print("Carrier after delivery:", condition2.sum())
print("Unique affected orders:", anomalies["order_id"].nunique())

print("\nAnomalies by order status:\n")

print(summary.to_string(index=False))

print("\nFirst 10 affected orders:\n")

print(report.head(10).to_string(index=False))


# 11. Save reports

report.to_csv(
    data_folder / "date_anomaly_report.csv",
    index=False
)

summary.to_csv(
    data_folder / "date_anomaly_summary.csv",
    index=False
)

print("\nDate anomaly investigation completed!")

print("Detailed report and summary saved successfully.")