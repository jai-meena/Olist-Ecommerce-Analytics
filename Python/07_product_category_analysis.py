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

orders = pd.read_csv(data_folder / "olist_orders_dataset.csv")

order_items = pd.read_csv(data_folder / "olist_order_items_dataset.csv")

products = pd.read_csv(data_folder / "olist_products_dataset.csv")

category_translation = pd.read_csv(
    data_folder / "product_category_name_translation.csv"
)


# ==========================================
# 3. EXCLUDE CANCELLED AND UNAVAILABLE ORDERS
# ==========================================

valid_orders = orders[
    ~orders["order_status"].isin(["canceled", "unavailable"])
].copy()


# ==========================================
# 4. MERGE ORDER ITEMS WITH PRODUCTS
# ==========================================

items_products = order_items.merge(
    products[["product_id", "product_category_name"]],
    on="product_id",
    how="left"
)


# ==========================================
# 5. MERGE WITH CATEGORY TRANSLATION
# ==========================================

items_products = items_products.merge(
    category_translation,
    on="product_category_name",
    how="left"
)


# ==========================================
# 6. HANDLE MISSING CATEGORY NAMES
# ==========================================

items_products["product_category_name_english"] = (
    items_products["product_category_name_english"]
    .fillna("Unknown")
)


# ==========================================
# 7. KEEP VALID ORDERS ONLY
# ==========================================

valid_items = items_products[
    items_products["order_id"].isin(valid_orders["order_id"])
].copy()


# ==========================================
# 8. CATEGORY PERFORMANCE ANALYSIS
# ==========================================

category_analysis = valid_items.groupby(
    "product_category_name_english"
).agg(
    total_revenue=("price", "sum"),
    total_items_sold=("order_item_id", "count"),
    unique_orders=("order_id", "nunique"),
    average_item_price=("price", "mean")
).reset_index()


# ==========================================
# 9. SORT BY REVENUE
# ==========================================

category_analysis = category_analysis.sort_values(
    by="total_revenue",
    ascending=False
)


# ==========================================
# 10. ROUND NUMERIC VALUES
# ==========================================

category_analysis["total_revenue"] = (
    category_analysis["total_revenue"].round(2)
)

category_analysis["average_item_price"] = (
    category_analysis["average_item_price"].round(2)
)


# ==========================================
# 11. DISPLAY TOP 10 CATEGORIES
# ==========================================

print("\n========== TOP 10 PRODUCT CATEGORIES BY REVENUE ==========\n")

print(
    category_analysis.head(10).to_string(index=False)
)


# ==========================================
# 12. DISPLAY TOP 10 BY ITEMS SOLD
# ==========================================

top_selling_categories = category_analysis.sort_values(
    by="total_items_sold",
    ascending=False
)

print("\n========== TOP 10 PRODUCT CATEGORIES BY ITEMS SOLD ==========\n")

print(
    top_selling_categories.head(10).to_string(index=False)
)


# ==========================================
# 13. DISPLAY UNKNOWN CATEGORY INFORMATION
# ==========================================

unknown_category = category_analysis[
    category_analysis["product_category_name_english"] == "Unknown"
]

print("\n========== UNKNOWN CATEGORY SUMMARY ==========\n")

if not unknown_category.empty:
    print(unknown_category.to_string(index=False))
else:
    print("No unknown categories found.")


# ==========================================
# 14. SAVE COMPLETE CATEGORY REPORT
# ==========================================

category_analysis.to_csv(
    data_folder / "product_category_analysis.csv",
    index=False
)


print("\nProduct category analysis completed successfully!")

print("Report saved: product_category_analysis.csv")