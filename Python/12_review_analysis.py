import pandas as pd
from pathlib import Path

# Project paths
project_folder = Path(__file__).resolve().parent.parent
data_folder = project_folder / "Data" / "Processed dataset"

# Load datasets
reviews = pd.read_csv(data_folder / "olist_order_reviews_dataset.csv")
orders = pd.read_csv(data_folder / "olist_orders_dataset.csv")
order_items = pd.read_csv(data_folder / "olist_order_items_dataset.csv")
products = pd.read_csv(data_folder / "olist_products_dataset.csv")
translation = pd.read_csv(
    data_folder / "product_category_name_translation.csv"
)

# Convert date columns
date_columns = [
    "order_delivered_customer_date",
    "order_estimated_delivery_date"
]

for column in date_columns:
    orders[column] = pd.to_datetime(
        orders[column], errors="coerce"
    )

# Remove rows without a valid review score
reviews = reviews.dropna(subset=["review_score"]).copy()

# ==========================================
# 1. OVERALL CUSTOMER SATISFACTION
# ==========================================

print("\n========== OVERALL REVIEW SUMMARY ==========\n")

total_reviews = len(reviews)
average_score = reviews["review_score"].mean()
unique_reviewed_orders = reviews["order_id"].nunique()

print(f"Total Review Records: {total_reviews:,}")
print(f"Unique Reviewed Orders: {unique_reviewed_orders:,}")
print(f"Average Review Score: {average_score:.2f} / 5")

# ==========================================
# 2. REVIEW SCORE DISTRIBUTION
# ==========================================

review_distribution = reviews.groupby("review_score").agg(
    total_reviews=("review_id", "count"),
    unique_orders=("order_id", "nunique")
).reset_index()

review_distribution["review_percentage"] = (
    review_distribution["total_reviews"] / total_reviews * 100
).round(2)

print("\n========== REVIEW SCORE DISTRIBUTION ==========\n")
print(review_distribution.to_string(index=False))

# ==========================================
# 3. POSITIVE, NEUTRAL AND NEGATIVE REVIEWS
# ==========================================

def classify_review(score):
    if score >= 4:
        return "Positive"
    elif score == 3:
        return "Neutral"
    else:
        return "Negative"


reviews["review_category"] = reviews["review_score"].apply(
    classify_review
)

sentiment_analysis = reviews.groupby("review_category").agg(
    total_reviews=("review_id", "count"),
    unique_orders=("order_id", "nunique")
).reset_index()

sentiment_analysis["review_percentage"] = (
    sentiment_analysis["total_reviews"] / total_reviews * 100
).round(2)

print("\n========== CUSTOMER SENTIMENT ANALYSIS ==========\n")
print(sentiment_analysis.to_string(index=False))

# ==========================================
# 4. REVIEW SCORE VS DELIVERY PERFORMANCE
# ==========================================

delivery_data = orders[
    [
        "order_id",
        "order_status",
        "order_delivered_customer_date",
        "order_estimated_delivery_date"
    ]
].copy()

delivery_data = delivery_data[
    delivery_data["order_status"] == "delivered"
].dropna(
    subset=[
        "order_delivered_customer_date",
        "order_estimated_delivery_date"
    ]
).copy()

delivery_data["is_late"] = (
    delivery_data["order_delivered_customer_date"]
    > delivery_data["order_estimated_delivery_date"]
)

review_delivery = reviews.merge(
    delivery_data[["order_id", "is_late"]],
    on="order_id",
    how="inner"
)

review_delivery["delivery_status"] = review_delivery[
    "is_late"
].map({
    True: "Late Delivery",
    False: "On Time / Early"
})

delivery_review_analysis = review_delivery.groupby(
    "delivery_status"
).agg(
    total_reviews=("review_id", "count"),
    average_review_score=("review_score", "mean")
).reset_index()

delivery_review_analysis["average_review_score"] = (
    delivery_review_analysis["average_review_score"].round(2)
)

print("\n========== REVIEW SCORE BY DELIVERY STATUS ==========\n")
print(delivery_review_analysis.to_string(index=False))

# ==========================================
# 5. REVIEW SCORE BY PRODUCT CATEGORY
# ==========================================

category_data = order_items[
    ["order_id", "product_id"]
].merge(
    products[["product_id", "product_category_name"]],
    on="product_id",
    how="left"
)

category_data = category_data.merge(
    translation,
    on="product_category_name",
    how="left"
)

category_data["product_category_name_english"] = (
    category_data["product_category_name_english"].fillna("Unknown")
)

# One order can contain multiple products from the same category.
# Keep one order-category combination to avoid duplicate reviews.
category_data = category_data[
    ["order_id", "product_category_name_english"]
].drop_duplicates()

category_reviews = category_data.merge(
    reviews[["order_id", "review_id", "review_score"]],
    on="order_id",
    how="inner"
)

category_review_analysis = category_reviews.groupby(
    "product_category_name_english"
).agg(
    total_reviews=("review_id", "count"),
    average_review_score=("review_score", "mean")
).reset_index()

category_review_analysis["average_review_score"] = (
    category_review_analysis["average_review_score"].round(2)
)

category_review_analysis = category_review_analysis.sort_values(
    by="average_review_score",
    ascending=False
)

print("\n========== TOP 10 CATEGORIES BY REVIEW SCORE ==========\n")
print(category_review_analysis.head(10).to_string(index=False))

print("\n========== BOTTOM 10 CATEGORIES BY REVIEW SCORE ==========\n")
print(
    category_review_analysis.tail(10)
    .sort_values("average_review_score")
    .to_string(index=False)
)

# ==========================================
# 6. SAVE REPORTS
# ==========================================

review_distribution.to_csv(
    data_folder / "review_score_distribution.csv",
    index=False
)

sentiment_analysis.to_csv(
    data_folder / "customer_sentiment_analysis.csv",
    index=False
)

delivery_review_analysis.to_csv(
    data_folder / "delivery_review_analysis.csv",
    index=False
)

category_review_analysis.to_csv(
    data_folder / "category_review_analysis.csv",
    index=False
)

print("\nReview analysis completed successfully!")

print("\nReports saved:")
print("1. review_score_distribution.csv")
print("2. customer_sentiment_analysis.csv")
print("3. delivery_review_analysis.csv")
print("4. category_review_analysis.csv")
