-- 1. Total Revenue
SELECT SUM(payment_value) AS total_revenue
FROM order_payments;

-- 2. Monthly Sales Trend
SELECT DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS month,
       SUM(payment_value) AS revenue
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
GROUP BY month
ORDER BY month;

-- 3. Top 10 Selling Products
SELECT product_id, COUNT(order_id) AS total_orders
FROM order_items
GROUP BY product_id
ORDER BY total_orders DESC
LIMIT 10;

-- 4. Customer Segmentation (New vs Returning)
SELECT customer_id,
       COUNT(order_id) AS order_count,
       CASE WHEN COUNT(order_id) = 1 THEN 'New' ELSE 'Returning' END AS customer_type
FROM orders
GROUP BY customer_id;

-- 5. Average Order Value
SELECT AVG(payment_value) AS avg_order_value
FROM order_payments;

-- 6. Top Categories by Revenue
SELECT p.product_category_name, SUM(pay.payment_value) AS total_revenue
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
JOIN order_payments pay ON oi.order_id = pay.order_id
GROUP BY p.product_category_name
ORDER BY total_revenue DESC
LIMIT 10;

-- 7. State-wise Sales
SELECT c.customer_state, SUM(p.payment_value) AS revenue
FROM orders o
JOIN order_payments p ON o.order_id = p.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY revenue DESC;

-- 8. Payment Methods Usage
SELECT payment_type, COUNT(payment_value) AS count
FROM order_payments
GROUP BY payment_type
ORDER BY count DESC;
