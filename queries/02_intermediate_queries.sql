-- ============================
-- INTERMEDIATE SQL QUERIES
-- Joins, aggregates, category analysis
-- ============================

-- 1. Sales by category
SELECT 
    p.category,
    SUM(oi.price * oi.quantity) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

-- 2. Total quantity sold by product
SELECT 
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id
ORDER BY units_sold DESC;

-- 3. Monthly revenue
SELECT 
    SUBSTR(order_date, 1, 7) AS month,
    SUM(oi.price * oi.quantity) AS revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY month
ORDER BY month;

-- 4. Payment method breakdown
SELECT 
    payment_method,
    COUNT(*) AS num_orders
FROM orders
GROUP BY payment_method;

-- 5. Average order value per customer
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    AVG(order_value) AS avg_order_value
FROM (
    SELECT 
        o.customer_id,
        o.order_id,
        SUM(oi.price * oi.quantity) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY o.order_id
) AS order_values
JOIN customers c ON c.customer_id = order_values.customer_id
GROUP BY c.customer_id;

-- 6. New vs. returning customers by month
WITH customer_months AS (
    SELECT 
        customer_id,
        MIN(order_date) AS first_purchase
    FROM orders
    GROUP BY customer_id
),
monthly_orders AS (
    SELECT 
        o.customer_id,
        o.order_id,
        SUBSTR(order_date, 1, 7) AS month
    FROM orders o
)
SELECT 
    m.month,
    SUM(CASE WHEN m.month = SUBSTR(c.first_purchase, 1, 7) THEN 1 ELSE 0 END) AS new_customers,
    SUM(CASE WHEN m.month >  SUBSTR(c.first_purchase, 1, 7) THEN 1 ELSE 0 END) AS returning_customers
FROM monthly_orders m
JOIN customer_months c ON m.customer_id = c.customer_id
GROUP BY m.month
ORDER BY m.month;
