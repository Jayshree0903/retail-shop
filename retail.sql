-- Step 1: Create and Use Database
CREATE DATABASE IF NOT EXISTS retail_store;
USE retail_store;

-- Step 2: Drop tables if they already exist
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- Step 3: Create Tables

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

-- Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

-- Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order Items Table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Step 4: Insert Sample Data

-- Insert into Customers
INSERT INTO customers VALUES 
(1, 'Abhishek Srivastava', 'abhishek@email.com', 'Delhi'),
(2, 'Riya Sharma', 'riya@email.com', 'Mumbai');

-- Insert into Products
INSERT INTO products VALUES 
(101, 'Smartphone', 'Electronics', 15000.00, 50),
(102, 'Headphones', 'Electronics', 2000.00, 100),
(103, 'Notebook', 'Stationery', 50.00, 200);

-- Insert into Orders
INSERT INTO orders VALUES 
(1001, 1, '2025-08-01'),
(1002, 2, '2025-08-02');

-- Insert into Order Items
INSERT INTO order_items VALUES 
(1, 1001, 101, 1),
(2, 1001, 103, 3),
(3, 1002, 102, 2);

-- Step 5: Useful Queries

-- Query 1: Orders with customer name and total amount
SELECT o.order_id, c.name AS customer_name, o.order_date,
       SUM(p.price * oi.quantity) AS total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id, c.name, o.order_date;

-- Query 2: Top-selling products
SELECT p.name, SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_sold DESC;

-- Query 3: Products with stock less than 50
SELECT * FROM products
WHERE stock < 50;

-- Query 4: Total sales by category
SELECT p.category, SUM(p.price * oi.quantity) AS total_sales
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.category;