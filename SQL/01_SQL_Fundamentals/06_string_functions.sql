
-- ============================================================
-- Project  : FoodApp SQL Analytics
-- Topic    : 06 - MySQL String Functions
-- Database : FoodApp
-- MySQL    : 8.0+
-- Questions: 10
-- ============================================================

USE FoodApp;


-- Q1. Combine customer first and last names into a full name.
-- Function: CONCAT()

SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    email
FROM customers;


-- Q2. Display restaurant names in uppercase.
-- Function: UPPER()

SELECT
    restaurant_id,
    UPPER(restaurant_name) AS restaurant_name_upper,
    cuisine
FROM restaurants;


-- Q3. Display promotion codes in lowercase.
-- Function: LOWER()

SELECT
    promotion_id,
    LOWER(promo_code) AS promo_code_lower,
    description
FROM promotions;


-- Q4. Find the length of each customer's email address.
-- Function: LENGTH()

SELECT
    customer_id,
    email,
    LENGTH(email) AS email_length
FROM customers;


-- Q5. Remove leading and trailing spaces from restaurant names.
-- Function: TRIM()

SELECT
    restaurant_id,
    restaurant_name,
    TRIM(restaurant_name) AS clean_restaurant_name
FROM restaurants;


-- Q6. Extract the first 5 characters of each order reference.
-- Function: SUBSTRING()

SELECT
    order_id,
    order_reference,
    SUBSTRING(order_reference, 1, 5) AS reference_prefix
FROM orders;


-- Q7. Replace 'Sector' with 'Sec' in customer area names.
-- Function: REPLACE()

SELECT
    customer_id,
    area,
    REPLACE(area, 'Sector', 'Sec') AS modified_area
FROM customers;


-- Q8. Extract the first 3 characters of each order reference.
-- Function: LEFT()

SELECT
    order_id,
    order_reference,
    LEFT(order_reference, 3) AS reference_prefix
FROM orders;


-- Q9. Extract the last 4 characters of each payment transaction reference.
-- Function: RIGHT()

SELECT
    payment_id,
    transaction_reference,
    RIGHT(transaction_reference, 4) AS reference_suffix
FROM payments;


-- Q10. Find the position of the first space in each customer's address.
-- Function: LOCATE()

SELECT
    customer_id,
    address_line,
    LOCATE(' ', address_line) AS space_position
FROM customers;


-- ============================================================
-- END OF LESSON 06
-- Topic: MySQL String Functions
-- Questions completed: 10/10
-- Status: Completed
-- ============================================================
