-- Day 3: SQL Aggregations
-- Aggregate Functions

-- 1. COUNT: Total sales records
SELECT COUNT(*) AS total_sales
FROM sales;

-- 2. SUM: Total revenue
SELECT SUM(amount) AS total_revenue
FROM sales;

-- 3. AVG: Average sales
SELECT AVG(amount) AS average_sales
FROM sales;

-- 4. MAX: Highest sale
SELECT MAX(amount) AS highest_sale
FROM sales;

-- 5. MIN: Lowest sale
SELECT MIN(amount) AS lowest_sale
FROM sales;

-- 6. GROUP BY: Region-wise sales
SELECT region, SUM(amount) AS total_sales
FROM sales
GROUP BY region;

-- 7. GROUP BY: Category-wise sales
SELECT category, SUM(amount) AS category_sales
FROM sales
GROUP BY category;

-- 8. HAVING: Filter categories by sales
SELECT category, SUM(amount) AS category_sales
FROM sales
GROUP BY category
HAVING SUM(amount) > 50000;

-- 9. WINDOW FUNCTION: Region-wise total
SELECT
    sale_id,
    region,
    product,
    amount,
    SUM(amount) OVER(
        PARTITION BY region
    ) AS region_total
FROM sales;