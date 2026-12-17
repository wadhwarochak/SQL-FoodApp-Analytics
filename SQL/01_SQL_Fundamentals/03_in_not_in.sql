-- FoodApp SQL Practice
-- Lesson 3: IN and NOT IN
-- Database: FoodApp
-- MySQL 8.0
-- Questions completed: 10

-- Q1. Customers in selected areas
SELECT customer_id, first_name, last_name, area
FROM foodapp.customers
WHERE area IN ('Sector 17', 'Sector 22', 'Sector 35', 'Sector 43');


-- Q2. Restaurants excluding selected cuisines
SELECT restaurant_id, restaurant_name, cuisine
FROM foodapp.restaurants
WHERE cuisine NOT IN ('North Indian', 'Chinese', 'Italian');


-- Q3. Orders with selected statuses
SELECT order_id, order_status, total_amount
FROM foodapp.orders
WHERE order_status IN ('delivered', 'cancelled', 'refunded');


-- Q4. Menu items excluding selected categories
SELECT menu_item_id, item_name, item_category, price
FROM foodapp.menu_items
WHERE item_category NOT IN ('starter', 'dessert', 'beverage');


-- Q5. Customers with active or inactive status
SELECT customer_id, first_name, last_name, customer_status
FROM foodapp.customers
WHERE customer_status IN ('active', 'inactive');


-- Q6. Payments made using selected payment methods
SELECT payment_id, order_id, payment_method, payment_status, amount
FROM foodapp.payments
WHERE payment_method IN ('UPI', 'Credit Card', 'Debit Card');


-- Q7. Deliveries excluding delivered and cancelled statuses
SELECT delivery_id, order_id, delivery_status, delivery_fee
FROM foodapp.deliveries
WHERE delivery_status NOT IN ('delivered', 'cancelled');


-- Q8. Restaurants in selected areas
SELECT restaurant_id, restaurant_name, area, cuisine
FROM foodapp.restaurants
WHERE area IN ('Sector 17', 'Sector 22', 'Sector 35');


-- Q9. Customers excluding selected areas
SELECT customer_id, first_name, last_name, area
FROM foodapp.customers
WHERE area NOT IN ('Sector 17', 'Sector 22', 'Sector 43');


-- Q10. Payments with selected statuses
SELECT payment_id, order_id, payment_status, payment_method, amount
FROM foodapp.payments
WHERE payment_status IN ('success', 'pending', 'failed');
