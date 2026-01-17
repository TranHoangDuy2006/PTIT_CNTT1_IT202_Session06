USE test;

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(15,2) NOT NULL
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL
);

CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO products (product_name, price) VALUES
('Laptop Gaming', 25000000),
('Chuột Không Dây', 350000),
('Tai Nghe Bluetooth', 700000),
('Bàn Phím Cơ', 1500000),
('Màn Hình 27"', 4500000),
('Ổ Cứng SSD 1TB', 2200000),
('Loa Bluetooth', 900000),
('Webcam Full HD', 800000);

INSERT INTO orders (order_date) VALUES
('2024-01-01'), ('2024-01-05'), ('2024-01-10'),
('2024-01-15'), ('2024-01-20'), ('2024-01-25');

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 3, 25000000),
(2, 1, 2, 25000000),
(3, 1, 1, 25000000),
(1, 2, 5, 350000),
(3, 2, 4, 350000),
(4, 2, 3, 350000),
(2, 3, 4, 700000),
(4, 3, 3, 700000),
(5, 3, 5, 700000),
(2, 4, 3, 1500000),
(3, 4, 2, 1500000),
(4, 5, 2, 4500000),
(5, 5, 3, 4500000),
(3, 6, 6, 2200000),
(5, 7, 4, 900000),
(6, 7, 3, 900000),
(6, 8, 5, 800000);

SELECT products.product_name AS ProductName, SUM(order_items.quantity) AS TotalQuantitySold, ROUND(SUM(order_items.quantity * order_items.unit_price), 0) AS TotalRevenue, ROUND(AVG(order_items.unit_price), 0) AS AvgPrice
FROM products
JOIN order_items ON products.id = order_items.product_id
GROUP BY products.id, products.product_name
HAVING SUM(order_items.quantity) >= 10
ORDER BY TotalRevenue DESC
LIMIT 5;