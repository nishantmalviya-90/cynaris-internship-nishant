
-- Cynaris Internship
-- Week 1 Day 3: SQL Aggregations & Window Functions

-- Query 1: Count total orders
SELECT
    COUNT(*) AS total_orders
FROM orders;


-- Query 2: Calculate total sales
SELECT
    SUM(quantity * unit_price_at_purchase) AS total_sales
FROM order_items;


-- Query 3: Calculate average product price
SELECT
    AVG(unit_price) AS average_price
FROM products;


-- Query 4: Find highest product price
SELECT
    MAX(unit_price) AS highest_price
FROM products;


-- Query 5: Find lowest product price
SELECT
    MIN(unit_price) AS lowest_price
FROM products;


-- Query 6: Region-wise order count
SELECT
    shipping_state AS region,
    COUNT(*) AS total_orders
FROM orders
GROUP BY shipping_state
ORDER BY total_orders DESC;


-- Query 7: Category-wise sales
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price_at_purchase) AS total_sales,
    SUM(oi.quantity) AS total_quantity
FROM order_items AS oi
INNER JOIN products AS p
    ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;


-- Query 8: Month-wise sales
SELECT
    strftime('%Y-%m', o.order_date) AS sales_month,
    SUM(oi.quantity * oi.unit_price_at_purchase) AS monthly_sales,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY strftime('%Y-%m', o.order_date)
ORDER BY sales_month;


-- Window Function: Region-wise total sales
SELECT
    o.order_id,
    o.shipping_state AS region,
    SUM(oi.quantity * oi.unit_price_at_purchase) AS order_amount,
    SUM(SUM(oi.quantity * oi.unit_price_at_purchase))
        OVER(PARTITION BY o.shipping_state) AS region_total_sales
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.shipping_state
ORDER BY
    region,
    order_amount DESC;
