# Data Quality Scorecard

## Week 2 - Day 6: Data Governance

### 1. Dataset Overview

- Dataset: Indian E-commerce Customers
- Total Records: 700
- Total Columns: 7
- Missing Values: 0
- Duplicate Rows: 0

### 2. DAMA-DMBOK Data Quality Assessment

| Dimension    | Result       | Observation                        |
| ------------ | ------------ | ---------------------------------- |
| Completeness | PASS         | No missing values                  |
| Accuracy     | NOT VERIFIED | Source reference unavailable       |
| Consistency  | PASS         | No inconsistent segment formatting |
| Timeliness   | NOT VERIFIED | Freshness SLA not confirmed        |
| Uniqueness   | PASS         | Customer IDs and emails unique     |
| Validity     | PASS         | Emails and signup dates valid      |

### 3. Great Expectations Results

Initial validation:

- Total expectations: 8
- Passed: 8
- Failed: 0

Injected error validation:

- Total expectations: 8
- Passed: 5
- Failed: 3
- All 3 intentional errors detected.

### 4. PII Classification and Protection

| Column           | Classification      | Protection Strategy          |
| ---------------- | ------------------- | ---------------------------- |
| customer_id      | Internal Identifier | Tokenization where required  |
| customer_name    | PII                 | Mask names in non-production |
| email            | PII                 | Mask or tokenize email       |
| city             | Location Data       | Restrict access              |
| state            | Location Data       | Restrict access              |
| signup_date      | Non-sensitive       | Standard access control      |
| customer_segment | Business Data       | Role-based access            |

### 5. Improvement Recommendations

1. Verify accuracy against the original source system.
2. Define an agreed data freshness SLA.
3. Run Great Expectations validation automatically during ingestion.
4. Mask customer names and emails in non-production environments.
5. Monitor duplicate customer IDs and invalid email formats.
6. Maintain a data quality report for BI dashboard consumers.

### 6. Conclusion

The customer dataset passed all 8 initial automated quality checks.
Three intentionally injected data quality errors were successfully
detected by Great Expectations.

Accuracy and timeliness require further verification.
