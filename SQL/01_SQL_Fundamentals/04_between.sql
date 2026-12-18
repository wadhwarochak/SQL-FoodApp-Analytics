-- FoodApp SQL Practice
-- Lesson 4: BETWEEN
-- Database: FoodApp
-- Platform: MySQL 8.0
-- Questions completed: 10

-- Q1. Orders within a total amount range
SELECT order_id, customer_id, total_amount, order_status
FROM foodapp.orders
WHERE total_amount BETWEEN 500 AND 2000;


-- Q2. Menu items within a price range
SELECT menu_item_id, item_name, item_category, price
FROM foodapp.menu_items
WHERE price BETWEEN 100 AND 500;


-- Q3. Orders within a date range
-- Note: order_datetime is DATETIME.
-- This BETWEEN condition includes midnight at the start of March 31,
-- but not the rest of that day.
SELECT order_id, customer_id, order_datetime, total_amount
FROM foodapp.orders
WHERE order_datetime BETWEEN '2026-01-01' AND '2026-03-31';


-- Q4. Restaurants within an average rating range
SELECT restaurant_id, restaurant_name, cuisine, average_rating
FROM foodapp.restaurants
WHERE average_rating BETWEEN 3.5 AND 4.5;


-- Q5. Customers within a signup date range
SELECT customer_id, first_name, last_name, signup_date
FROM foodapp.customers
WHERE signup_date BETWEEN '2025-01-01' AND '2025-06-30';


-- Q6. Payments within an amount range
SELECT payment_id, order_id, payment_method, payment_status, amount
FROM foodapp.payments
WHERE amount BETWEEN 500 AND 3000;


-- Q7. Deliveries within an estimated time range
SELECT delivery_id, order_id, estimated_minutes, actual_minutes
FROM foodapp.deliveries
WHERE estimated_minutes BETWEEN 20 AND 45;


-- Q8. Menu items within a calorie range
SELECT menu_item_id, item_name, item_category, calories
FROM foodapp.menu_items
WHERE calories BETWEEN 200 AND 600;


-- Q9. Restaurants within a delivery radius range
SELECT restaurant_id, restaurant_name, delivery_radius_km
FROM foodapp.restaurants
WHERE delivery_radius_km BETWEEN 3 AND 8;


-- Q10. Orders within a subtotal range
SELECT order_id, customer_id, subtotal, total_amount
FROM foodapp.orders
WHERE subtotal BETWEEN 300 AND 1500;
