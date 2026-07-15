-- Aggregate queries with functions and GROUP BY
USE AmazonDB;

SELECT c.category_name,
       COUNT(p.product_id) AS total_products,
       ROUND(AVG(p.price), 2) AS average_price
FROM products p
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_products DESC;

SELECT u.user_id,
       u.full_name,
       COUNT(o.order_id) AS total_orders,
       ROUND(SUM(o.total_amount), 2) AS total_spend
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name
ORDER BY total_spend DESC;

SELECT s.seller_name,
       COUNT(DISTINCT p.product_id) AS products_listed,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM sellers s
JOIN products p ON s.seller_id = p.seller_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY s.seller_id, s.seller_name
ORDER BY revenue DESC;

SELECT MONTH(order_date) AS month_num,
       COUNT(*) AS orders_placed,
       ROUND(SUM(total_amount), 2) AS revenue
FROM orders
GROUP BY MONTH(order_date)
HAVING revenue > 0
ORDER BY month_num;

SELECT c.category_name,
       SUM(oi.quantity) AS total_units_sold,
       ROUND(SUM(oi.line_total), 2) AS category_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY category_revenue DESC;

SELECT order_status,
       COUNT(*) AS order_count,
       ROUND(AVG(total_amount), 2) AS average_order_value
FROM orders
GROUP BY order_status
ORDER BY average_order_value DESC;

SELECT DATE_FORMAT(order_date, '%Y-%m-%d') AS order_day,
       ROUND(SUM(total_amount), 2) AS daily_revenue
FROM orders
GROUP BY order_day
ORDER BY order_day DESC
LIMIT 10;
