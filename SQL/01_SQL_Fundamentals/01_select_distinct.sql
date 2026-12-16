
-- =====================================================
-- Project  : FoodApp SQL Analytics
-- Database : FoodApp
-- Topic    : SELECT and DISTINCT
-- Level    : Beginner
-- Questions: 5
-- =====================================================

USE foodapp;

-- Q1: Display all customer records
SELECT *
FROM customers;

-- Q2: Display customer names and contact details
SELECT customer_id, first_name, last_name, email, phone
FROM customers;

-- Q3: Find unique customer areas
SELECT DISTINCT area
FROM customers
ORDER BY area;

-- Q4: Find unique restaurant cuisines
SELECT DISTINCT cuisine
FROM restaurants
ORDER BY cuisine;

-- Q5: Display order details
SELECT order_id, customer_id, order_datetime, order_status
FROM orders;
