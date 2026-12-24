-- ============================================================
-- FoodApp SQL Analytics
-- Lesson 07: Date and Time Functions
-- Database: FoodApp (MySQL 8.0)
-- Questions: 10
-- ============================================================

USE FoodApp;

-- Q1. Extract the year from each customer's signup date.
SELECT customer_id, first_name, signup_date,
       YEAR(signup_date) AS signup_year
FROM customers;

-- Q2. Extract the month from each customer's signup date.
SELECT customer_id, first_name, signup_date,
       MONTH(signup_date) AS signup_month
FROM customers;

-- Q3. Extract the day of the month from each customer's signup date.
SELECT customer_id, first_name, signup_date,
       DAY(signup_date) AS signup_day
FROM customers;

-- Q4. Display the current date alongside each customer.
SELECT customer_id, first_name, signup_date,
       CURDATE() AS current_date
FROM customers;

-- Q5. Calculate the number of days since each customer signed up.
SELECT customer_id, first_name, signup_date,
       DATEDIFF(CURDATE(), signup_date) AS days_since_signup
FROM customers;

-- Q6. Extract only the date portion from each order timestamp.
SELECT order_id, order_reference, order_datetime,
       DATE(order_datetime) AS order_date
FROM orders;

-- Q7. Extract the hour from each order timestamp.
SELECT order_id, order_datetime,
       HOUR(order_datetime) AS order_hour
FROM orders;

-- Q8. Extract the minute from each payment timestamp.
SELECT payment_id, payment_datetime,
       MINUTE(payment_datetime) AS payment_minute
FROM payments;

-- Q9. Display each order's date in YYYY-MM format.
-- %Y = four-digit year; %y = two-digit year.
SELECT order_id, order_datetime,
       DATE_FORMAT(order_datetime, '%Y-%m') AS order_month
FROM orders;

-- Q10. Calculate delivery duration in minutes.
-- Exclude deliveries without a delivery timestamp.
SELECT delivery_id, assigned_at, delivered_at,
       TIMESTAMPDIFF(MINUTE, assigned_at, delivered_at) AS delivery_duration_minutes
FROM deliveries
WHERE delivered_at IS NOT NULL;

-- End of Lesson 07
