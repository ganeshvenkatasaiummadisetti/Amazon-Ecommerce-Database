-- Performance-oriented and advanced analytics queries
USE AmazonDB;

SELECT p.product_id,
       p.product_name,
       p.price,
       c.category_name
FROM products p
JOIN categories c ON p.category_id = c.category_id
WHERE p.price > 2000
ORDER BY p.price DESC
LIMIT 20;

SELECT u.user_id,
       u.full_name,
       COUNT(o.order_id) AS total_orders,
       ROUND(SUM(o.total_amount), 2) AS total_spend
FROM users u
JOIN orders o ON u.user_id = o.user_id
WHERE o.order_status = 'Delivered'
GROUP BY u.user_id, u.full_name
ORDER BY total_spend DESC
LIMIT 15;

SELECT s.seller_name,
       COUNT(DISTINCT p.product_id) AS products_listed,
       ROUND(SUM(oi.line_total), 2) AS seller_revenue
FROM sellers s
JOIN products p ON s.seller_id = p.seller_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY s.seller_id, s.seller_name
ORDER BY seller_revenue DESC;

SELECT pr.product_name,
       ROUND(AVG(r.rating), 2) AS average_rating,
       COUNT(r.review_id) AS review_count
FROM products pr
LEFT JOIN reviews r ON pr.product_id = r.product_id
GROUP BY pr.product_id, pr.product_name
HAVING average_rating >= 4
ORDER BY average_rating DESC, review_count DESC;

SELECT MONTH(o.order_date) AS month_num,
       COUNT(*) AS orders_count,
       ROUND(SUM(o.total_amount), 2) AS revenue
FROM orders o
WHERE o.order_status IN ('Delivered', 'Shipped')
GROUP BY MONTH(o.order_date)
ORDER BY month_num;
