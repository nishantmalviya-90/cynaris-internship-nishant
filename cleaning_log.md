# Data Cleaning Log – Week 2 Day 4

## 1. Project Overview

**Project:** Indian E-Commerce Data Cleaning  
**Objective:** Identify and handle missing values, duplicates, outliers and inconsistent string values.

## 2. Datasets Used

| Dataset     | Original Rows | Columns |
| ----------- | ------------: | ------: |
| Customers   |           700 |       7 |
| Orders      |         1,826 |       7 |
| Order Items |         4,613 |       6 |
| Products    |            60 |       6 |

## 3. Missing Value Analysis

Total missing values identified: **111**

| Dataset     | Column        | Missing Before | Missing After |
| ----------- | ------------- | -------------: | ------------: |
| Orders      | shipping_city |             17 |             0 |
| Order Items | discount_pct  |             94 |             0 |

### Imputation Decisions

- **shipping_city:** Filled 17 missing values using customer city mapping through `customer_id`.
- **discount_pct:** Filled 94 missing values using mode imputation (0%).

## 4. Imputation Techniques Practised

| Technique    | Column Used    | Practice                    |
| ------------ | -------------- | --------------------------- |
| Mean         | unit_cost      | Mean imputation             |
| Median       | unit_price     | Median imputation           |
| Mode         | payment_method | Mode imputation             |
| Forward-fill | shipping_city  | Forward-fill on sample data |

Mean, median and mode demonstrations were performed on separate practice copies. Forward-fill was demonstrated using sample data. These demonstrations did not modify the original datasets.

## 5. Outlier Detection

Used the Interquartile Range (IQR) method:

- Q1 = 25th percentile
- Q3 = 75th percentile
- IQR = Q3 − Q1
- Lower Bound = Q1 − 1.5 × IQR
- Upper Bound = Q3 + 1.5 × IQR

Analysed the following numerical columns:

- quantity
- discount_pct
- unit_price_at_purchase
- unit_cost
- unit_price

**Result:** No outliers detected in the five selected columns. No records were removed or capped.

## 6. String Standardisation

- Checked string columns for leading and trailing spaces.
- No extra spaces or casing-related unique-value variations were detected.
- Applied whitespace trimming to string columns.
- Converted email addresses to lowercase.
- Preserved original readable casing of names and location values.
- No confirmed spelling errors were identified.

## 7. Before and After Data Quality Comparison

| Dataset     | Missing Before | Missing After | Duplicates Before | Duplicates After |
| ----------- | -------------: | ------------: | ----------------: | ---------------: |
| Customers   |              0 |             0 |                 0 |                0 |
| Orders      |             17 |             0 |                 0 |                0 |
| Order Items |             94 |             0 |                 0 |                0 |
| Products    |              0 |             0 |                 0 |                0 |
| **Total**   |        **111** |         **0** |             **0** |            **0** |

All original dataset row counts were preserved.

## 8. Final Deliverable

**File:** `cleaned_dataset.csv`

- Total Rows: 4,613
- Total Columns: 23
- Missing Values: 0
- Duplicate Rows: 0

The final dataset was consolidated using order, customer, product and order-item identifiers.

## 9. Conclusion

The data cleaning workflow successfully handled all 111 missing values, checked duplicates, performed IQR-based outlier detection and standardised string columns.

The consolidated dataset passed final validation with zero missing values and zero duplicate rows.
