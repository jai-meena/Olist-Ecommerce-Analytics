import pandas as pd
from pathlib import Path

# Project folder location
project_folder = Path(__file__).resolve().parent.parent

# Dataset location
file_path = project_folder / "Data" / "Processed dataset" / "olist_orders_dataset.csv"

# Read dataset
df = pd.read_csv(file_path)

# Analyse orders according to status
analysis = df.groupby("order_status").agg(
    total_orders=("order_id", "count"),
    approved_date_missing=("order_approved_at", lambda x: x.isna().sum()),
    carrier_date_missing=("order_delivered_carrier_date", lambda x: x.isna().sum()),
    customer_date_missing=("order_delivered_customer_date", lambda x: x.isna().sum())
).reset_index()

# Calculate missing date percentages
columns = {
    "approved_date_missing": "order_approved_at",
    "carrier_date_missing": "order_delivered_carrier_date",
    "customer_date_missing": "order_delivered_customer_date"
}

for missing_col, date_col in columns.items():
    analysis[date_col + "_missing_percent"] = (
        analysis[missing_col] / analysis["total_orders"] * 100
    ).round(2)

# Display results
print("\nORDER STATUS ANALYSIS\n")
print(analysis.to_string(index=False))

# Save report
output_path = (
    project_folder / "Data" / "Processed dataset"
    / "order_status_missing_dates_analysis.csv"
)

analysis.to_csv(output_path, index=False)

print("\nAnalysis completed successfully!")
print("Report saved at:", output_path)