CREATE DATABASE IF NOT EXISTS shop_db;

USE shop_db;

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    status ENUM('pending', 'shipped', 'delivered')
        DEFAULT 'pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id)
) ENGINE=InnoDB;

INSERT INTO customers (name, email) VALUES
('Sara El Amrani', 'sara@example.com'),
('Youssef Benali', 'youssef@example.com'),
('Imane Alaoui', 'imane@example.com'),
('Hamza Idrissi', 'hamza@example.com'),
('Nour Berrada', 'nour@example.com'),
('Anas Tahiri', 'anas@example.com');

INSERT INTO orders (customer_id, total, status) VALUES
(1, 150.50, 'delivered'),
(2, 200.00, 'shipped'),
(3, 75.25, 'pending'),
(4, 320.00, 'delivered'),
(5, 450.00, 'shipped'),
(6, 120.00, 'pending'),
(1, 250.00, 'delivered'),
(2, 180.00, 'delivered'),
(3, 95.00, 'shipped'),
(4, 600.00, 'delivered'),
(5, 85.50, 'pending'),
(6, 350.00, 'delivered');

SHOW TABLES;

SELECT * FROM customers;

SELECT * FROM orders;

SELECT COUNT(*) AS total_customers FROM customers;

SELECT COUNT(*) AS total_orders FROM orders;