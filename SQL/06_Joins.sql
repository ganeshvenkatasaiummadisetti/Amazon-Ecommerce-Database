-- JOIN queries across tables
USE AmazonDB;

SELECT u.full_name, o.order_id, o.total_amount, o.order_status
FROM users u
JOIN orders o ON u.user_id = o.user_id
ORDER BY o.order_id;

SELECT o.order_id, p.payment_method, p.amount, p.payment_status
FROM orders o
JOIN payments p ON o.order_id = p.order_id;

SELECT p.product_name, c.category_name, s.seller_name
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN sellers s ON p.seller_id = s.seller_id
ORDER BY p.product_name;

SELECT u.full_name, o.order_id, oi.quantity, pr.product_name
FROM users u
JOIN orders o ON u.user_id = o.user_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products pr ON oi.product_id = pr.product_id
ORDER BY o.order_id, oi.order_item_id;

SELECT u.full_name,
       o.order_id,
       p.payment_method,
       p.payment_status,
       s.shipment_status
FROM users u
JOIN orders o ON u.user_id = o.user_id
LEFT JOIN payments p ON o.order_id = p.order_id
LEFT JOIN shipments s ON o.order_id = s.order_id
ORDER BY o.order_id;

SELECT p.product_name,
       c.category_name,
       s.seller_name,
       SUM(oi.quantity) AS units_sold
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN sellers s ON p.seller_id = s.seller_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name, c.category_name, s.seller_name
ORDER BY units_sold DESC
LIMIT 15;
