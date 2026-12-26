-- ============================================================================
-- COTA Academy | Module 02: SQL & Relational Querying
-- Cutubka 2aad: Weydiimaha SQL ee Falanqaynta Xogta
-- Dataset: data/sample_horn_retail_sales.csv (table name: retail_sales)
-- ============================================================================

-- 1. Basic Preview & Filtering (Soo saarista & Shaandhaynta Xogta)
-- Find all completed orders in Hargeisa (case-insensitive)
SELECT
    order_id,
    order_date,
    UPPER(SUBSTR(city, 1, 1)) || LOWER(SUBSTR(city, 2)) AS clean_city,
    product,
    units_sold,
    unit_price_usd,
    (units_sold * unit_price_usd) AS revenue_usd
FROM retail_sales
WHERE LOWER(city) = 'hargeisa'
  AND units_sold IS NOT NULL
  AND unit_price_usd IS NOT NULL
ORDER BY order_date;


-- 2. Data Quality Audit (Hubinta Tayada Xogta)
-- Detect rows with missing units or unit price
SELECT order_id, city, product, units_sold, unit_price_usd
FROM retail_sales
WHERE units_sold IS NULL OR unit_price_usd IS NULL;


-- 3. Revenue by City (Wadarta Dakhliga Magaalo Kasta)
SELECT
    UPPER(SUBSTR(city, 1, 1)) || LOWER(SUBSTR(city, 2)) AS clean_city,
    COUNT(*) AS total_orders,
    SUM(units_sold) AS total_units,
    ROUND(SUM(units_sold * unit_price_usd), 2) AS total_revenue_usd
FROM retail_sales
WHERE units_sold IS NOT NULL AND unit_price_usd IS NOT NULL
GROUP BY clean_city
ORDER BY total_revenue_usd DESC;


-- 4. Mobile Money Payment Method Breakdown (Hababka Lacag-bixinta: ZAAD, EVC Plus, Sahal)
SELECT
    payment_method,
    COUNT(*) AS order_count,
    ROUND(SUM(units_sold * unit_price_usd), 2) AS revenue_usd,
    ROUND(AVG(units_sold * unit_price_usd), 2) AS avg_order_value_usd
FROM retail_sales
WHERE units_sold IS NOT NULL AND unit_price_usd IS NOT NULL
GROUP BY payment_method
ORDER BY revenue_usd DESC;


-- 5. Window Function: Rank Products by Revenue Within Each Category
-- (Kala sarreynta Alaabta iyadoo la adeegsanayo Window Functions)
WITH product_sales AS (
    SELECT
        category,
        product,
        ROUND(SUM(units_sold * unit_price_usd), 2) AS total_revenue_usd
    FROM retail_sales
    WHERE units_sold IS NOT NULL AND unit_price_usd IS NOT NULL
    GROUP BY category, product
)
SELECT
    category,
    product,
    total_revenue_usd,
    RANK() OVER (PARTITION BY category ORDER BY total_revenue_usd DESC) AS category_rank
FROM product_sales
ORDER BY category, category_rank;
