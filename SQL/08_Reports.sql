-- Business-oriented reports
USE AmazonDB;

SELECT DATE_FORMAT(order_date, '%Y-%m') AS month_label,
       COUNT(*) AS orders_count,
       ROUND(SUM(total_amount), 2) AS monthly_revenue
FROM orders
GROUP BY month_label
ORDER BY month_label;

SELECT p.product_name,
       SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 5;

SELECT u.full_name, u.email
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL
ORDER BY u.full_name;

SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity = 0
ORDER BY product_name;

SELECT shipment_status, COUNT(*) AS shipment_count
FROM shipments
GROUP BY shipment_status
ORDER BY shipment_count DESC;
