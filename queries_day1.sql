
-- Day 1: SQL Fundamentals
-- Cynaris Data Analyst Internship

-- Query 1: Retrieve all customer records
SELECT * FROM customers;

-- Query 2: Retrieve specific columns
SELECT customer_name, city
FROM customers;

-- Query 3: Filter customers by city
SELECT *
FROM customers
WHERE city = 'Bhopal';

-- Query 4: AND operator
SELECT customer_name, city, age
FROM customers
WHERE city = 'Bhopal' AND age > 25;

-- Query 5: OR operator
SELECT customer_name, city, age
FROM customers
WHERE city = 'Bhopal' OR city = 'Indore';

-- Query 6: NOT operator
SELECT customer_name, city, age
FROM customers
WHERE NOT city = 'Bhopal';

-- Query 7: LIKE operator
SELECT customer_name, city
FROM customers
WHERE customer_name LIKE 'R%';

-- Query 8: IN operator
SELECT customer_name, city
FROM customers
WHERE city IN ('Bhopal', 'Indore', 'Delhi');

-- Query 9: BETWEEN operator
SELECT customer_name, age
FROM customers
WHERE age BETWEEN 25 AND 30;

-- Query 10: IS NULL operator
SELECT customer_name, email
FROM customers
WHERE email IS NULL;
