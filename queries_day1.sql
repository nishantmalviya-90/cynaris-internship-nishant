
-- Query 1: Display all customers
SELECT *
FROM customers;


-- Query 2: Find customers from Kochi
SELECT *
FROM customers
WHERE city = 'Kochi';


-- Query 3: Find VIP customers from Kochi
SELECT *
FROM customers
WHERE city = 'Kochi'
AND customer_segment = 'VIP';


-- Query 4: Find customers from Kochi or Chennai
SELECT *
FROM customers
WHERE city = 'Kochi'
OR city = 'Chennai';


-- Query 5: Find customers who are NOT VIP
SELECT *
FROM customers
WHERE NOT customer_segment = 'VIP';


-- Query 6: Find customers whose name starts with A
SELECT *
FROM customers
WHERE customer_name LIKE 'A%';


-- Query 7: Find customers from selected cities
SELECT *
FROM customers
WHERE city IN ('Kochi', 'Chennai', 'Mumbai');


-- Query 8: Find products within a price range
SELECT *
FROM products
WHERE unit_price BETWEEN 1000 AND 10000;


-- Query 9: Find customers with missing email
SELECT *
FROM customers
WHERE email IS NULL;


-- Query 10: Find delivered orders paid by Cash on Delivery
SELECT *
FROM orders
WHERE order_status = 'Delivered'
AND payment_method = 'Cash on Delivery';
