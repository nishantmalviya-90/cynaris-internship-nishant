
-- ============================================
-- CYNARIS INTERNSHIP
-- WEEK 1 - DAY 4
-- SQL SUBQUERIES & CTEs
-- ============================================


-- 1. NON-CORRELATED SUBQUERY
-- Find orders with above-average sales

SELECT
    order_id,
    order_amount
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.unit_price_at_purchase) AS order_amount
    FROM orders AS o
    INNER JOIN order_items AS oi
        ON o.order_id = oi.order_id
    GROUP BY o.order_id
)
WHERE order_amount > (
    SELECT AVG(order_amount)
    FROM (
        SELECT
            SUM(oi.quantity * oi.unit_price_at_purchase) AS order_amount
        FROM orders AS o
        INNER JOIN order_items AS oi
            ON o.order_id = oi.order_id
        GROUP BY o.order_id
    )
)
ORDER BY order_amount DESC;


-- ============================================
-- 2. CORRELATED SUBQUERY
-- Find top-performing order in each region
-- ============================================

SELECT
    o.order_id,
    o.shipping_state AS region,
    SUM(oi.quantity * oi.unit_price_at_purchase) AS order_amount
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.shipping_state
HAVING SUM(oi.quantity * oi.unit_price_at_purchase) = (
    SELECT MAX(region_sales.order_amount)
    FROM (
        SELECT
            o2.order_id,
            o2.shipping_state,
            SUM(oi2.quantity * oi2.unit_price_at_purchase) AS order_amount
        FROM orders AS o2
        INNER JOIN order_items AS oi2
            ON o2.order_id = oi2.order_id
        GROUP BY
            o2.order_id,
            o2.shipping_state
    ) AS region_sales
    WHERE region_sales.shipping_state = o.shipping_state
)
ORDER BY region;


-- ============================================
-- 3. REWRITE NESTED SUBQUERY USING CTE
-- Find orders with above-average sales
-- ============================================

WITH order_sales AS (
    SELECT
        o.order_id,
        o.shipping_state AS region,
        SUM(oi.quantity * oi.unit_price_at_purchase) AS order_amount
    FROM orders AS o
    INNER JOIN order_items AS oi
        ON o.order_id = oi.order_id
    GROUP BY
        o.order_id,
        o.shipping_state
)
SELECT
    order_id,
    region,
    order_amount
FROM order_sales
WHERE order_amount > (
    SELECT AVG(order_amount)
    FROM order_sales
)
ORDER BY order_amount DESC;


-- ============================================
-- 4. CHAIN TWO CTEs IN A SINGLE QUERY
-- Generate region-wise sales summary
-- ============================================

WITH order_sales AS (
    SELECT
        o.order_id,
        o.shipping_state AS region,
        SUM(oi.quantity * oi.unit_price_at_purchase) AS order_amount
    FROM orders AS o
    INNER JOIN order_items AS oi
        ON o.order_id = oi.order_id
    GROUP BY
        o.order_id,
        o.shipping_state
),

region_summary AS (
    SELECT
        region,
        COUNT(*) AS total_orders,
        SUM(order_amount) AS region_sales
    FROM order_sales
    GROUP BY region
)

SELECT
    region,
    total_orders,
    region_sales
FROM region_summary
ORDER BY region_sales DESC;
