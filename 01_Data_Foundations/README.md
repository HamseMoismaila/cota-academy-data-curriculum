# Module 01: Data Foundations & Cleaning
*Cutubka 1aad: Aasaaska Xogta iyo Nadiifinta*

## Learning Objectives / Ujeeddooyinka Barashada
1. Understand structured tabular data: rows (*safaf*), columns (*tiirar*), and data types (*noocyada xogta*).
2. Audit raw datasets for common real-world errors before analyzing:
   - **Inconsistent casing** (*kala duwanaanshaha xarfaha*): e.g., `hargeisa` vs. `Hargeisa`, `mogadishu` vs. `Mogadishu` in `data/sample_horn_retail_sales.csv`.
   - **Missing values** (*qiimayaasha maqan*): e.g., blank `units_sold` in `ORD-1010` and blank `unit_price_usd` in `ORD-1020`.
   - **Duplicate IDs** (*nuqullada soo noqnoqda*): verifying `order_id` uniqueness.
3. Choose the right cleaning decision: **Drop** (*tirtir*), **Impute** (*buuxi iyadoo la adeegsanayo celcelis/dhexdhexaad*), or **Flag** (*calaamadee*).

## Hands-On Exercise / Layli Farsamo
Open [`../data/sample_horn_retail_sales.csv`](../data/sample_horn_retail_sales.csv) in Excel, Google Sheets, or Python and complete:
1. Standardize all city names to Title Case (`Hargeisa`, `Mogadishu`).
2. Identify the 2 rows with missing numeric values (`ORD-1010` and `ORD-1020`) and document how you would handle each.
3. Compute `total_revenue_usd = units_sold * unit_price_usd` for all valid rows.
