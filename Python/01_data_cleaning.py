import pandas as pd
from pathlib import Path

# --------------------------------
# 1. SET PROJECT FOLDER PATHS
# --------------------------------

project_folder = Path(__file__).resolve().parent.parent

raw_folder = project_folder / "Data" / "Raw dataset"
processed_folder = project_folder / "Data" / "Processed dataset"

processed_folder.mkdir(parents=True, exist_ok=True)


# --------------------------------
# 2. FIND ALL CSV FILES
# --------------------------------

files = list(raw_folder.glob("*.csv"))

print("\n========== DATA PROFILING ==========")

print("Raw folder:", raw_folder)
print("CSV files found:", len(files))

for file in files:
    print(file.name)


# --------------------------------
# 3. VALIDATE FILES
# --------------------------------

if len(files) == 0:
    raise FileNotFoundError(
        "No CSV files found! Check your Data/Raw dataset folder."
    )


# --------------------------------
# 4. CREATE REPORT LISTS
# --------------------------------

cleaning_summary = []
missing_report = []


# --------------------------------
# 5. PROCESS EACH CSV FILE
# --------------------------------

for file in files:

    print(f"\nProcessing: {file.name}")

    df = pd.read_csv(file)

    original_rows = len(df)

    original_missing = int(df.isnull().sum().sum())

    original_duplicates = int(df.duplicated().sum())

    # Remove exact duplicate rows
    df_cleaned = df.drop_duplicates().copy()

    final_rows = len(df_cleaned)

    remaining_missing = int(
        df_cleaned.isnull().sum().sum()
    )

    # Save cleaned file
    output_file = processed_folder / file.name

    df_cleaned.to_csv(output_file, index=False)

    # Summary report
    cleaning_summary.append({

        "File": file.name,
        "Original Rows": original_rows,
        "Original Columns": len(df.columns),
        "Duplicates Removed": original_duplicates,
        "Final Rows": final_rows,
        "Missing Before": original_missing,
        "Missing After": remaining_missing

    })

    # Column-wise missing values
    for column in df_cleaned.columns:

        missing_report.append({

            "File": file.name,
            "Column": column,
            "Missing Values": int(
                df_cleaned[column].isnull().sum()
            ),
            "Data Type": str(df_cleaned[column].dtype),
            "Unique Values": int(
                df_cleaned[column].nunique()
            )

        })

    print("Original Rows:", original_rows)
    print("Duplicates Removed:", original_duplicates)
    print("Final Rows:", final_rows)


# --------------------------------
# 6. SAVE REPORTS
# --------------------------------

summary_df = pd.DataFrame(cleaning_summary)

missing_df = pd.DataFrame(missing_report)

summary_df.to_csv(
    processed_folder / "cleaning_summary.csv",
    index=False
)

missing_df.to_csv(
    processed_folder / "missing_values_report.csv",
    index=False
)


# --------------------------------
# 7. FINAL RESULT
# --------------------------------

print("\n========== FINAL RESULT ==========")

print("Total CSV files processed:", len(files))

print("Reports saved successfully!")

print("Location:", processed_folder)

print("\nCleaning process completed!")