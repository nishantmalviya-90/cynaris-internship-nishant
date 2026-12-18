-- Day 2: SQL Joins
-- Create orders table

CREATE TABLE IF NOT EXISTS orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    product_name TEXT,
    amount INTEGER
);

-- Insert sample orders

INSERT OR IGNORE INTO orders VALUES
(101, 1, 'Laptop', 50000),
(102, 2, 'Mobile', 20000),
(103, 2, 'Headphones', 3000),
(104, 4, 'Keyboard', 1500),
(105, 999, 'Mouse', 800);

-- INNER JOIN
SELECT c.customer_name, o.order_id, o.product_name, o.amount
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id;


-- LEFT JOIN
SELECT c.customer_name, o.order_id, o.product_name, o.amount
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id;


-- RIGHT JOIN
SELECT c.customer_name, o.order_id, o.product_name, o.amount
FROM customers AS c
RIGHT JOIN orders AS o
ON c.customer_id = o.customer_id;


-- FULL OUTER JOIN
SELECT c.customer_name, o.order_id, o.product_name, o.amount
FROM customers AS c
FULL OUTER JOIN orders AS o
ON c.customer_id = o.customer_id;


-- DISTINCT
SELECT DISTINCT city
FROM customers;


-- SELF JOIN
SELECT
    c1.customer_name AS customer_1,
    c2.customer_name AS customer_2,
    c1.city
FROM customers AS c1
INNER JOIN customers AS c2
ON c1.city = c2.city
AND c1.customer_id < c2.customer_id;


-- TABLE AND COLUMN ALIAS
SELECT
    c.customer_name AS name,
    c.city AS customer_city,
    o.order_id AS order_number
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id;