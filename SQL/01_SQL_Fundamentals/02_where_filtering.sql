
-- =====================================================
-- Project  : FoodApp SQL Analytics
-- Database : FoodApp
-- Topic    : WHERE Filtering
-- Level    : Beginner
-- Questions: 10
-- =====================================================

USE foodapp;

-- Q1: Customers belonging to Sector 43
SELECT *
FROM customers
WHERE area = 'Sector 43';

-- Q2: Active customers
SELECT *
FROM customers
WHERE customer_status = 'active';

-- Q3: Delivered orders
SELECT *
FROM orders
WHERE order_status = 'delivered';

-- Q4: Orders above 1000
SELECT *
FROM orders
WHERE total_amount > 1000;

-- Q5: Punjabi restaurants
SELECT *
FROM restaurants
WHERE cuisine = 'Punjabi';

-- Q6: Active customers from Sector 43
SELECT *
FROM customers
WHERE area = 'Sector 43'
AND customer_status = 'active';

-- Q7: Cancelled or refunded orders
SELECT *
FROM orders
WHERE order_status = 'cancelled'
OR order_status = 'refunded';

-- Q8: Restaurants rated above 4
SELECT *
FROM restaurants
WHERE average_rating > 4;

-- Q9: Orders between 500 and 1500
SELECT *
FROM orders
WHERE total_amount BETWEEN 500 AND 1500;

-- Q10: Customers outside Sector 43
SELECT *
FROM customers
WHERE area != 'Sector 43';
