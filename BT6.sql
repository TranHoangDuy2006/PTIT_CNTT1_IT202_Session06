USE test;

DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL
);

DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
	id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

INSERT INTO customers (name, email) VALUES
('Nguyen Van A', 'a@gmail.com'),
('Tran Thi B', 'b@gmail.com'),
('Le Van C',    'c@gmail.com'),
('Pham Hong D', 'd@gmail.com');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2024-01-10',  3000000),
(1, '2024-02-11',  5000000),
(1, '2024-03-05',  4000000),
(1, '2024-04-01',  3000000),
(2, '2024-01-15',  3000000),
(2, '2024-02-20',  3000000),
(2, '2024-03-18',  3000000),
(3, '2024-01-12', 10000000),
(3, '2024-04-15', 10000000),
(4, '2024-02-01', 1500000);

SELECT customers.id AS CustomerID, customers.name AS CustomerName, COUNT(orders.id) AS TotalOrders, SUM(orders.total_amount) AS TotalSpent, AVG(orders.total_amount) AS AVGOrderValue
FROM customers
JOIN orders ON orders.customer_id = customers.id 
GROUP BY customers.id, customers.name
HAVING COUNT(orders.id) >= 3 
AND SUM(orders.total_amount) > 10000000
ORDER BY TotalSpent DESC;