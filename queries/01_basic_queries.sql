-- ============================
-- BASIC SQL QUERIES
-- Retail / E-commerce Analysis
-- ============================

-- 1. Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 2. Total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- 3. Total revenue
SELECT SUM(price * quantity) AS total_revenue
FROM order_items;

-- 4. Top 5 customers by number of orders
SELECT c.customer_id, c.first_name, c.last_name, COUNT(o.order_id) AS num_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY num_orders DESC
LIMIT 5;

-- 5. Top 5 customers by total spending
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(oi.price * oi.quantity) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- 6. Number of products per category
SELECT category, COUNT(*) AS num_products
FROM products
GROUP BY category;

-- 7. Gender breakdown of customers
SELECT gender, COUNT(*) AS count
FROM customers
GROUP BY gender;

-- 8. Average customer age
SELECT AVG(age) AS avg_age
FROM customers;

-- 9. First 10 orders with customer name
SELECT 
    o.order_id,
    o.order_date,
    c.first_name || ' ' || c.last_name AS customer_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_date
LIMIT 10;

-- 10. Revenue per order
SELECT 
    o.order_id,
    SUM(oi.price * oi.quantity) AS order_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id
ORDER BY order_revenue DESC;
