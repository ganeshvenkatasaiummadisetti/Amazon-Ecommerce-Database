-- Seed data for the Amazon-style ecommerce database
USE AmazonDB;

INSERT INTO users (full_name, email, phone, password_hash) VALUES
('Aarav Sharma', 'aarav@example.com', '9876543210', 'hash_aarav'),
('Meera Patel', 'meera@example.com', '9123456780', 'hash_meera'),
('Rohan Verma', 'rohan@example.com', '9988776655', 'hash_rohan'),
('Neha Singh', 'neha@example.com', '9955667788', 'hash_neha'),
('Karan Kumar', 'karan@example.com', '9090909090', 'hash_karan'),
('Priya Nair', 'priya@example.com', '9876501234', 'hash_priya'),
('Vikram Rao', 'vikram@example.com', '9765432109', 'hash_vikram'),
('Anjali Gupta', 'anjali@example.com', '9098765432', 'hash_anjali'),
('Siddharth Das', 'siddharth@example.com', '9800001122', 'hash_siddharth'),
('Pooja Iyer', 'pooja@example.com', '9345678901', 'hash_pooja');

INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Phones, laptops, and accessories'),
('Fashion', 'Clothing and apparel'),
('Home & Kitchen', 'Furniture and cooking essentials'),
('Books', 'Educational and entertainment reading'),
('Sports', 'Fitness and outdoor products');

INSERT INTO sellers (seller_name, contact_name, email, phone) VALUES
('TechHub', 'Amit Shah', 'amit@techhub.com', '9000000001'),
('StyleMart', 'Nisha Menon', 'nisha@stylemart.com', '9000000002'),
('HomeNest', 'Deepak Rao', 'deepak@homenest.com', '9000000003'),
('ReadWell', 'Chetan Joshi', 'chetan@readwell.com', '9000000004'),
('FitGear', 'Ritu Bhatia', 'ritu@fitgear.com', '9000000005');

INSERT INTO products (product_name, description, price, stock_quantity, category_id, seller_id) VALUES
('Wireless Mouse', 'Ergonomic 2.4GHz wireless mouse', 799.00, 45, 1, 1),
('Noise Cancelling Headphones', 'Over-ear Bluetooth headphones', 4999.00, 20, 1, 1),
('Smartphone', '128GB Android smartphone', 24999.00, 15, 1, 1),
('Running Shoes', 'Lightweight mesh running shoes', 3499.00, 30, 5, 5),
('Yoga Mat', 'Non-slip exercise mat', 1299.00, 25, 5, 5),
('Leather Jacket', 'Premium winter leather jacket', 8999.00, 12, 2, 2),
('Cotton T-Shirt', 'Soft cotton round neck tee', 799.00, 50, 2, 2),
('Coffee Maker', 'Automatic drip coffee maker', 2599.00, 18, 3, 3),
('Dinner Set', 'Ceramic 6-piece dinner set', 3499.00, 22, 3, 3),
('Python Programming Book', 'Hands-on Python for beginners', 1299.00, 40, 4, 4),
('Data Science Handbook', 'Practical guide to analytics', 1899.00, 35, 4, 4),
('Gaming Keyboard', 'Mechanical RGB keyboard', 4499.00, 17, 1, 1);

INSERT INTO addresses (user_id, street, city, state, postal_code, country, address_type, is_default) VALUES
(1, '101 MG Road', 'Bengaluru', 'Karnataka', '560001', 'India', 'Home', TRUE),
(2, '22 Park Street', 'Kolkata', 'West Bengal', '700001', 'India', 'Home', TRUE),
(3, '7 Sector 15', 'Noida', 'Uttar Pradesh', '201301', 'India', 'Office', FALSE),
(4, '88 Gulmohar Lane', 'Mumbai', 'Maharashtra', '400001', 'India', 'Home', TRUE),
(5, '5 Main Road', 'Chennai', 'Tamil Nadu', '600001', 'India', 'Home', TRUE),
(6, '33 Rosewood Avenue', 'Hyderabad', 'Telangana', '500001', 'India', 'Office', FALSE),
(7, '12 Lotus Colony', 'Pune', 'Maharashtra', '411001', 'India', 'Home', TRUE),
(8, '4 Market Street', 'Ahmedabad', 'Gujarat', '380001', 'India', 'Home', TRUE),
(9, '17 River View', 'Jaipur', 'Rajasthan', '302001', 'India', 'Home', TRUE),
(10, '29 Hill Road', 'Lucknow', 'Uttar Pradesh', '226001', 'India', 'Home', TRUE);

INSERT INTO orders (user_id, shipping_address_id, total_amount, order_status) VALUES
(1, 1, 5398.00, 'Delivered'),
(2, 2, 24999.00, 'Delivered'),
(3, 3, 3499.00, 'Shipped'),
(4, 4, 1299.00, 'Pending'),
(5, 5, 8999.00, 'Delivered'),
(6, 6, 799.00, 'Cancelled'),
(7, 7, 4999.00, 'Delivered'),
(8, 8, 2599.00, 'Pending'),
(9, 9, 1899.00, 'Delivered'),
(10, 10, 4499.00, 'Delivered');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, line_total) VALUES
(1, 1, 2, 799.00, 1598.00),
(1, 4, 1, 3499.00, 3499.00),
(2, 3, 1, 24999.00, 24999.00),
(3, 4, 1, 3499.00, 3499.00),
(4, 10, 1, 1299.00, 1299.00),
(5, 6, 1, 8999.00, 8999.00),
(6, 7, 1, 799.00, 799.00),
(7, 2, 1, 4999.00, 4999.00),
(8, 8, 1, 2599.00, 2599.00),
(9, 11, 1, 1899.00, 1899.00),
(10, 12, 1, 4499.00, 4499.00);

INSERT INTO payments (order_id, payment_method, transaction_id, amount, payment_status) VALUES
(1, 'Card', 'TXN1001', 5398.00, 'Paid'),
(2, 'UPI', 'TXN1002', 24999.00, 'Paid'),
(3, 'Card', 'TXN1003', 3499.00, 'Paid'),
(4, 'COD', 'TXN1004', 1299.00, 'Pending'),
(5, 'Net Banking', 'TXN1005', 8999.00, 'Paid'),
(6, 'Card', 'TXN1006', 799.00, 'Refunded'),
(7, 'UPI', 'TXN1007', 4999.00, 'Paid'),
(8, 'Card', 'TXN1008', 2599.00, 'Pending'),
(9, 'UPI', 'TXN1009', 1899.00, 'Paid'),
(10, 'Card', 'TXN1010', 4499.00, 'Paid');

INSERT INTO reviews (user_id, product_id, rating, review_text) VALUES
(1, 1, 5, 'Excellent mouse for everyday use'),
(2, 3, 4, 'Great display and battery life'),
(3, 4, 5, 'Very comfortable while running'),
(4, 10, 4, 'Great book for beginners'),
(5, 6, 5, 'Looks premium and fits well'),
(6, 7, 3, 'Good quality but a bit small'),
(7, 2, 5, 'Best headphones I have owned'),
(8, 8, 4, 'Makes coffee very easily'),
(9, 11, 5, 'Highly practical and well written'),
(10, 12, 4, 'Great typing experience');

INSERT INTO wishlist (user_id, product_id) VALUES
(1, 2),
(2, 6),
(3, 8),
(4, 11),
(5, 5),
(6, 12);

INSERT INTO cart (user_id, product_id, quantity) VALUES
(1, 2, 1),
(2, 7, 2),
(3, 9, 1),
(4, 10, 1),
(5, 11, 1),
(6, 12, 1);

INSERT INTO shipments (order_id, carrier, tracking_number, shipped_date, delivered_date, shipment_status) VALUES
(1, 'BlueDart', 'BD1001', '2026-01-15 10:00:00', '2026-01-18 16:00:00', 'Delivered'),
(2, 'DTDC', 'DT1002', '2026-01-16 09:00:00', '2026-01-19 13:00:00', 'Delivered'),
(3, 'FedEx', 'FE1003', '2026-01-17 11:00:00', NULL, 'Shipped'),
(5, 'BlueDart', 'BD1005', '2026-01-20 08:00:00', '2026-01-22 15:00:00', 'Delivered'),
(7, 'DTDC', 'DT1007', '2026-01-21 12:00:00', '2026-01-24 12:00:00', 'Delivered'),
(9, 'FedEx', 'FE1009', '2026-01-23 14:00:00', '2026-01-25 10:00:00', 'Delivered'),
(10, 'BlueDart', 'BD1010', '2026-01-27 09:00:00', NULL, 'Pending');
