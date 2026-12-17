# Data Cleaning Log – Titanic Dataset

## 1. Dataset Overview

- Dataset: Titanic Dataset
- Original Rows: 891
- Original Columns: 12
- Tool: Python, Pandas, NumPy

## 2. Data Quality Issues

- Total Missing Values: 866
- Age: 177 missing values
- Cabin: 687 missing values
- Embarked: 2 missing values
- Duplicate Rows: 0

## 3. Cleaning Operations

- Handled missing Age values using median imputation.
- Handled missing Cabin values using the selected imputation strategy.
- Handled missing Embarked values using mode imputation.
- Detected outliers in Age and Fare using the IQR method.
- Applied IQR-based capping to Age and Fare.
- Standardised text values in Sex and Embarked columns.

## 4. Before vs After

| Metric         | Before | After |
| -------------- | -----: | ----: |
| Rows           |    891 |   891 |
| Columns        |     12 |    12 |
| Missing Values |    866 |     0 |
| Duplicate Rows |      0 |     0 |

## 5. Final Deliverable

- Cleaned dataset: `data/cleaned_dataset.csv`
- Notebook: `notebooks/data_cleaning.ipynb`

## 6. Conclusion

The dataset was cleaned successfully. All missing values were handled, duplicate records were checked, and outliers were capped using the IQR method. The cleaned dataset is ready for further analysis.
