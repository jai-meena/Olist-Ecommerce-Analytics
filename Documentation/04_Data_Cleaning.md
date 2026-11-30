
# 4. Data Cleaning

## 4.1 Overview

Data cleaning was performed using Python and the Pandas library to prepare the raw Olist e-commerce datasets for further analysis.

The cleaning process was designed to identify duplicate records, profile missing values, and create processed CSV files.

## 4.2 Tools & Libraries

- Python
- Pandas
- pathlib

## 4.3 Data Loading

- The script reads CSV files from the `Data/Raw dataset` folder.
- It automatically identifies all CSV files using Python's `Path` library.
- Processed files are stored in the `Data/Processed dataset` folder.
- The output folder is automatically created if it does not already exist.

## 4.4 Data Profiling

For each CSV file, the script checks:

- Original number of rows.
- Number of columns.
- Total missing values.
- Number of exact duplicate rows.
- Column-wise missing values.
- Column data types.
- Number of unique values in each column.

## 4.5 Duplicate Removal

Exact duplicate rows were identified using Pandas:

`df.duplicated()`

Duplicate records were removed using:

`df.drop_duplicates()`

The cleaned datasets were then saved as CSV files in the processed dataset folder.

## 4.6 Missing Values Analysis

Missing values were identified at both dataset and column levels.

The script generates a report containing:

- Dataset name.
- Column name.
- Number of missing values.
- Column data type.
- Number of unique values.

**Note:** This script reports missing values but does not fill or remove them.

## 4.7 Output Files

The cleaning process generates the following outputs:

| Output | Description |
|---|---|
| Processed CSV files | Datasets after exact duplicate removal |
| `cleaning_summary.csv` | Before-and-after row counts and cleaning summary |
| `missing_values_report.csv` | Column-wise missing values, data types and unique values |

## 4.8 Data Cleaning Workflow

1. Locate raw CSV files.
2. Validate that CSV files are available.
3. Load each dataset using Pandas.
4. Check missing values and duplicate records.
5. Remove exact duplicate rows.
6. Save processed datasets.
7. Generate cleaning and missing-value reports.

## 4.9 Limitations

- Only exact duplicate rows are removed.
- Missing values are reported but not handled by this script.
- No column-specific data correction or transformation is performed in this script.
- The script does not independently validate business rules or data accuracy.

## 4.10 Outcome

The Python cleaning script creates processed versions of the raw CSV datasets after removing exact duplicate rows. It also generates summary reports to support further data validation and exploratory data analysis.
