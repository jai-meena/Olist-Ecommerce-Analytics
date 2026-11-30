import pandas as pd
from pathlib import Path


# ==========================================
# 1. PROJECT AND DATA FOLDER PATHS
# ==========================================

project_folder = Path(__file__).resolve().parent.parent

data_folder = project_folder / "Data" / "Processed dataset"


# ==========================================
# 2. LOAD PAYMENT DATASET
# ==========================================

payments = pd.read_csv(
    data_folder / "olist_order_payments_dataset.csv"
)


# ==========================================
# 3. OVERALL PAYMENT SUMMARY
# ==========================================

total_payment_records = len(payments)

total_payment_value = payments["payment_value"].sum()

unique_orders = payments["order_id"].nunique()

average_payment_value = payments["payment_value"].mean()


print("\n========== OVERALL PAYMENT SUMMARY ==========\n")

print(f"Total Payment Records: {total_payment_records:,}")

print(f"Unique Orders: {unique_orders:,}")

print(f"Total Payment Value: R$ {total_payment_value:,.2f}")

print(f"Average Payment Record Value: R$ {average_payment_value:,.2f}")


# ==========================================
# 4. PAYMENT METHOD ANALYSIS
# ==========================================

payment_method_analysis = payments.groupby(
    "payment_type"
).agg(
    total_payment_records=("payment_type", "count"),
    unique_orders=("order_id", "nunique"),
    total_payment_value=("payment_value", "sum"),
    average_payment_value=("payment_value", "mean")
).reset_index()


# ==========================================
# 5. CALCULATE PAYMENT METHOD PERCENTAGES
# ==========================================

payment_method_analysis["record_percentage"] = (
    payment_method_analysis["total_payment_records"]
    / total_payment_records
    * 100
)

payment_method_analysis["value_percentage"] = (
    payment_method_analysis["total_payment_value"]
    / total_payment_value
    * 100
)


# ==========================================
# 6. ROUND VALUES
# ==========================================

numeric_columns = [
    "total_payment_value",
    "average_payment_value",
    "record_percentage",
    "value_percentage"
]

payment_method_analysis[numeric_columns] = (
    payment_method_analysis[numeric_columns].round(2)
)


# ==========================================
# 7. SORT BY PAYMENT VALUE
# ==========================================

payment_method_analysis = payment_method_analysis.sort_values(
    by="total_payment_value",
    ascending=False
)


print("\n========== PAYMENT METHOD ANALYSIS ==========\n")

print(
    payment_method_analysis.to_string(index=False)
)


# ==========================================
# 8. INSTALLMENT ANALYSIS
# ==========================================

installment_analysis = payments.groupby(
    "payment_installments"
).agg(
    total_payment_records=("order_id", "count"),
    unique_orders=("order_id", "nunique"),
    total_payment_value=("payment_value", "sum"),
    average_payment_value=("payment_value", "mean")
).reset_index()


installment_analysis = installment_analysis.sort_values(
    by="payment_installments"
)


installment_analysis[
    ["total_payment_value", "average_payment_value"]
] = installment_analysis[
    ["total_payment_value", "average_payment_value"]
].round(2)


print("\n========== INSTALLMENT ANALYSIS ==========\n")

print(
    installment_analysis.to_string(index=False)
)


# ==========================================
# 9. PAYMENT VALUE BY INSTALLMENT GROUP
# ==========================================

def classify_installments(value):

    if value == 0:
        return "Invalid / Zero"

    elif value == 1:
        return "Single Payment"

    elif value <= 3:
        return "2-3 Installments"

    elif value <= 6:
        return "4-6 Installments"

    else:
        return "7+ Installments"


payments["installment_group"] = (
    payments["payment_installments"].apply(
        classify_installments
    )
)


# Define logical category order
installment_order = [
    "Invalid / Zero",
    "Single Payment",
    "2-3 Installments",
    "4-6 Installments",
    "7+ Installments"
]


installment_group_analysis = payments.groupby(
    "installment_group"
).agg(
    total_payment_records=("order_id", "count"),
    unique_orders=("order_id", "nunique"),
    total_payment_value=("payment_value", "sum")
).reindex(installment_order).reset_index()


installment_group_analysis["total_payment_value"] = (
    installment_group_analysis["total_payment_value"].round(2)
)


print("\n========== INSTALLMENT GROUP ANALYSIS ==========\n")

print(
    installment_group_analysis.to_string(index=False)
)


# ==========================================
# 10. SAVE REPORTS
# ==========================================

payment_method_analysis.to_csv(
    data_folder / "payment_method_analysis.csv",
    index=False
)

installment_analysis.to_csv(
    data_folder / "installment_analysis.csv",
    index=False
)

installment_group_analysis.to_csv(
    data_folder / "installment_group_analysis.csv",
    index=False
)


# ==========================================
# 11. FINAL COMPLETION MESSAGE
# ==========================================

print("\nPayment analysis completed successfully!")

print("\nReports saved:")

print("1. payment_method_analysis.csv")

print("2. installment_analysis.csv")

print("3. installment_group_analysis.csv")