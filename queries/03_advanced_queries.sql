-- ============================
-- ADVANCED SQL QUERIES
-- Window functions, RFM, top-N analysis
-- ============================

-- 1. Revenue per customer WITH window ranking
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(oi.price * oi.quantity) AS total_revenue,
    RANK() OVER (ORDER BY SUM(oi.price * oi.quantity) DESC) AS revenue_rank
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id;

-- 2. Top 3 products per category
SELECT *
FROM (
    SELECT 
        p.category,
        p.product_name,
        SUM(oi.quantity) AS units_sold,
        ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(oi.quantity) DESC) AS rn
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY p.category, p.product_id
)
WHERE rn <= 3;

-- 3. Running revenue (cumulative monthly sales)
SELECT 
    month,
    SUM(revenue) OVER (ORDER BY month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_revenue
FROM (
    SELECT 
        SUBSTR(order_date, 1, 7) AS month,
        SUM(oi.price * oi.quantity) AS revenue
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY month
)
ORDER BY month;

-- 4. RFM: Recency, Frequency, Monetary
WITH last_order AS (
    SELECT 
        customer_id,
        MAX(order_date) AS last_purchase
    FROM orders
    GROUP BY customer_id
),
frequency AS (
    SELECT 
        customer_id,
        COUNT(order_id) AS order_count
    FROM orders
    GROUP BY customer_id
),
monetary AS (
    SELECT 
        c.customer_id,
        SUM(oi.price * oi.quantity) AS total_spent
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id
)
SELECT
    c.customer_id,
    JULIANDAY('2024-01-01') - JULIANDAY(l.last_purchase) AS recency_days,
    f.order_count AS frequency,
    m.total_spent AS monetary
FROM customers c
JOIN last_order l ON c.customer_id = l.customer_id
JOIN frequency f ON c.customer_id = f.customer_id
JOIN monetary  m ON c.customer_id = m.customer_id;

-- 5. Customer lifetime revenue percentiles
SELECT
    customer_id,
    total_revenue,
    NTILE(4) OVER (ORDER BY total_revenue DESC) AS revenue_quartile
FROM (
    SELECT 
        c.customer_id,
        SUM(oi.price * oi.quantity) AS total_revenue
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    GROUP BY c.customer_id
);
