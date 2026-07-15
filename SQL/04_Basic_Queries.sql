-- Basic queries for sanity checks
USE AmazonDB;

SELECT * FROM users ORDER BY user_id;
SELECT * FROM products WHERE price > 50000 ORDER BY price DESC;
SELECT * FROM products WHERE category_id = (SELECT category_id FROM categories WHERE category_name = 'Electronics') ORDER BY price;
SELECT * FROM products WHERE price BETWEEN 1000 AND 5000 ORDER BY price;

SELECT * FROM users WHERE user_id BETWEEN 1 AND 20 ORDER BY user_id;
SELECT * FROM products WHERE stock_quantity < 20 ORDER BY stock_quantity, price;
SELECT * FROM orders WHERE order_status IN ('Pending', 'Shipped') ORDER BY order_date DESC;
SELECT * FROM products WHERE product_name LIKE '%Product%' ORDER BY price DESC LIMIT 15;
