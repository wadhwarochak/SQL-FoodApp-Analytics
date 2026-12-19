
-- ============================================================
-- Project  : FoodApp SQL Analytics
-- Topic    : 05 - LIKE & Pattern Matching
-- Database : FoodApp
-- MySQL    : 8.0+
-- Questions: 10
-- ============================================================

USE FoodApp;


-- Q1. Find restaurants whose names start with 'Tandoori'.

SELECT
    restaurant_id,
    restaurant_name,
    cuisine
FROM restaurants
WHERE restaurant_name LIKE 'Tandoori%';


-- Q2. Find menu items containing the word 'Pizza'.

SELECT
    menu_item_id,
    item_name,
    item_category
FROM menu_items
WHERE item_name LIKE '%Pizza%';


-- Q3. Find restaurants whose names end with 'Dhaba'.

SELECT
    restaurant_id,
    restaurant_name,
    cuisine
FROM restaurants
WHERE restaurant_name LIKE '%Dhaba';


-- Q4. Find customers whose first names start with 'A'.

SELECT
    customer_id,
    first_name,
    last_name,
    email
FROM customers
WHERE first_name LIKE 'A%';


-- Q5. Find customers whose last names contain 'Sharma'.

SELECT
    customer_id,
    first_name,
    last_name,
    email
FROM customers
WHERE last_name LIKE '%Sharma%';


-- Q6. Find customers whose email addresses end with '@example.com'.

SELECT
    customer_id,
    first_name,
    email
FROM customers
WHERE email LIKE '%@example.com';


-- Q7. Find customers whose first names contain the letter 'a'.

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE first_name LIKE '%a%';


-- Q8. Find customers whose first names have exactly 5 characters.

SELECT
    customer_id,
    first_name
FROM customers
WHERE first_name LIKE '_____';


-- Q9. Find restaurants whose names start with 'T'
-- and contain 'Lounge' somewhere in the name.

SELECT
    restaurant_id,
    restaurant_name,
    cuisine
FROM restaurants
WHERE restaurant_name LIKE 'T%'
  AND restaurant_name LIKE '%Lounge%';


-- Q10. Find customers whose first names start with 'A'
-- and have exactly 5 characters.

SELECT
    customer_id,
    first_name,
    last_name
FROM customers
WHERE first_name LIKE 'A____';


-- ============================================================
-- END OF LESSON 05
-- Topic: LIKE & Pattern Matching
-- Questions completed: 10/10
-- Status: Completed
-- ============================================================
