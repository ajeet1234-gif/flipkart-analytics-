FLIPKART MARKETPLACE ANALYTICS - MESSY PYTHON PRACTICE DATA

IMPORTANT
- This is a separate intentionally messy COPY. Your clean source files are unchanged.
- Product/catalog tables are derived from the uploaded flipkard.csv.
- customers, orders, order_items, payments and returns contain synthetic learning/practice data.
- These are not actual Flipkart internal customer or transaction records.
- Some values were deliberately corrupted for data-cleaning practice.

TABLES
10 CSV files corresponding to the original 10-table project:
categories, brands, sellers, products, product_payment_modes,
customers, orders, order_items, payments, returns.

INTENTIONAL DATA QUALITY ISSUES
- Missing values in selected descriptive and non-key columns.
- Whitespace and inconsistent capitalization in text fields.
- Invalid/mixed-format date values.
- Numeric columns containing text, commas, currency symbols, N/A and negative test values.
- Duplicate rows in larger tables.
- Blank rows at the bottom of selected files.

IMPORTANT RELATIONSHIP RULE
Primary-key and foreign-key values were not deliberately changed. However, duplicate records can create duplicate primary keys until you identify and remove them.
Do not drop rows merely because a non-key field is blank. Inspect the column and choose a sensible treatment.
After cleaning, validate all PK/FK relationships again before loading into MySQL or Power BI.

SUGGESTED PYTHON WORKFLOW
1. Load each CSV with pandas.
2. Inspect shape, columns, dtypes, info(), describe(), isna().sum().
3. Remove fully blank rows.
4. Detect and remove duplicate records; check duplicate primary keys.
5. Strip whitespace and standardize text/case where appropriate.
6. Convert dates with pd.to_datetime(..., errors='coerce') and investigate newly created NaT values.
7. Convert numeric fields after removing commas/currency symbols; investigate invalid and negative values.
8. Handle missing values based on business meaning; do not blindly fill every column.
9. Recheck row counts, uniqueness, ranges, and PK/FK relationships.
10. Export cleaned tables to a NEW folder. Keep this raw messy folder unchanged.

CHALLENGE
Try cleaning without looking at the generation script. Keep a separate cleaning notebook and document each decision.
