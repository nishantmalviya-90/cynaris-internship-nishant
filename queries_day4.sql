-- Day 4: SQL Subqueries and CTEs

-- Task 1: Non-Correlated Subquery

-- Find sales records above average sales amount

SELECT *
FROM sales
WHERE amount > (
    SELECT AVG(amount)
    FROM sales
);

-- Task 2: Find top performer in each region

SELECT
    s1.sale_id,
    s1.region,
    s1.product,
    s1.amount
FROM sales AS s1
WHERE s1.amount = (
    SELECT MAX(s2.amount)
    FROM sales AS s2
    WHERE s2.region = s1.region
)
ORDER BY s1.region;

-- Task 3: Rewrite subquery using CTE

WITH average_sales AS (
    SELECT AVG(amount) AS avg_amount
    FROM sales
)

SELECT *
FROM sales
WHERE amount > (
    SELECT avg_amount
    FROM average_sales
);

-- Task 4: Chain two CTEs

WITH region_sales AS (
    SELECT
        region,
        SUM(amount) AS total_sales
    FROM sales
    GROUP BY region
),

high_sales_regions AS (
    SELECT
        region,
        total_sales
    FROM region_sales
    WHERE total_sales > 50000
)

SELECT *
FROM high_sales_regions
ORDER BY total_sales DESC;