
-- Week 1 Day 2: SQL JOINs

-- 1. INNER JOIN: Customers with their orders
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_date,
    o.order_status
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;


-- 2. LEFT JOIN: All customers, including those without orders
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_status
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id;


-- 3. RIGHT JOIN: All orders, including unmatched customers
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_status
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id;


-- 4. FULL OUTER JOIN: All customers and all orders
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id,
    o.order_status
FROM customers AS c
FULL OUTER JOIN orders AS o
    ON c.customer_id = o.customer_id;


-- 5. Self JOIN: Find different customers from the same city
SELECT
    c1.customer_name AS customer_one,
    c2.customer_name AS customer_two,
    c1.city
FROM customers AS c1
INNER JOIN customers AS c2
    ON c1.city = c2.city
    AND c1.customer_id < c2.customer_id;


-- 6. JOIN: Orders with their order items
SELECT
    o.order_id,
    o.order_date,
    oi.product_id,
    oi.quantity,
    oi.unit_price_at_purchase
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id;


-- 7. JOIN: Orders with product details
SELECT
    o.order_id,
    p.product_name,
    p.category,
    oi.quantity
FROM orders AS o
INNER JOIN order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN products AS p
    ON oi.product_id = p.product_id;


-- 8. Demonstrate repeated customer rows caused by JOIN
SELECT
    c.customer_id,
    c.customer_name,
    o.order_id
FROM customers AS c
INNER JOIN orders AS o
    ON c.customer_id = o.customer_id;


-- 9. Fix repeated customer rows when only customer records are needed
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);


-- 10. Aggregate order items before joining to avoid item-level repetition
SELECT
    o.order_id,
    o.order_date,
    item_summary.total_items
FROM orders AS o
LEFT JOIN (
    SELECT
        order_id,
        SUM(quantity) AS total_items
    FROM order_items
    GROUP BY order_id
) AS item_summary
    ON o.order_id = item_summary.order_id;
