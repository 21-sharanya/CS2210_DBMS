DROP DATABASE IF EXISTS Lab05_Joins;
CREATE DATABASE Lab05_Joins;
-- output 
-- 17:44:46	CREATE DATABASE Lab05_Joins	1 row(s) affected	0.015 sec

USE Lab05_Joins;
-- output
-- 17:44:46	USE Lab05_Joins	0 row(s) affected	0.000 sec

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
-- output 
-- 17:44:46	CREATE TABLE Customers (     
-- customer_id INT PRIMARY KEY,     
-- customer_name VARCHAR(50),     
-- city VARCHAR(50) )	0 row(s) affected	0.032 sec

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(50),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
-- output 
-- 17:44:46	CREATE TABLE Orders (     
-- order_id INT PRIMARY KEY,     
-- customer_id INT,     
-- product_name VARCHAR(50),   
--  order_date DATE,     
-- FOREIGN KEY (customer_id) REFERENCES Customers(customer_id) )	0 row(s) affected	0.047 sec

INSERT INTO Customers (customer_id, customer_name, city) VALUES
(1, 'A', 'Bangalore'),
(2, 'B', 'Delhi'),
(3, 'C', 'Mumbai'),
(4, 'D', 'Chennai');
-- output 
-- 17:44:46	INSERT INTO Customers (customer_id, customer_name, city) 
-- VALUES (1, 'A', 'Bangalore'), (2, 'B', 'Delhi'), (3, 'C', 'Mumbai'), (4, 'D', 'Chennai')	
-- 4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.015 sec

INSERT INTO Orders (order_id, customer_id, product_name, order_date) VALUES
(101, 1, 'Laptop', '2023-12-15'),
(102, 2, 'Smartphone', '2024-01-10'),
(103, 1, 'Headphones', '2024-02-20'),
(104, 3, 'Tablet', '2024-03-05');
-- output 
-- 17:44:46	INSERT INTO Orders (order_id, customer_id, product_name, order_date) 
-- VALUES (101, 1, 'Laptop', '2023-12-15'), 
-- (102, 2, 'Smartphone', '2024-01-10'), 
-- (103, 1, 'Headphones', '2024-02-20'),
--  (104, 3, 'Tablet', '2024-03-05')	
-- 4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.000 sec

SELECT * FROM Customers;
-- output 
-- 17:44:46	SELECT * FROM Customers LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Orders;
-- output 
-- 17:44:46	SELECT * FROM Orders LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT o.order_id, o.product_name, o.order_date, c.customer_name, c.city
FROM Orders o
INNER JOIN Customers c
ON o.customer_id = c.customer_id
WHERE c.city = 'Bangalore';
-- output 
-- 17:44:46	SELECT o.order_id, o.product_name, o.order_date, c.customer_name, c.city FROM Orders o INNER JOIN Customers c ON o.customer_id = c.customer_id WHERE c.city = 'Bangalore' 
-- LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec

SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.product_name, o.order_date
FROM Customers c
LEFT JOIN Orders o
ON c.customer_id = o.customer_id;
-- output
-- 17:44:46	SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.product_name, o.order_date FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id 
-- LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

SELECT o.order_id, o.product_name, o.order_date, c.customer_id, c.customer_name, c.city
FROM Orders o
RIGHT JOIN Customers c
ON o.customer_id = c.customer_id;
-- output 
-- 17:44:46	SELECT o.order_id, o.product_name, o.order_date, c.customer_id, c.customer_name, c.city FROM Orders o RIGHT JOIN Customers c ON o.customer_id = c.customer_id 
-- LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec


SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.product_name, o.order_date
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
UNION
SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.product_name, o.order_date
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;
-- output 
-- 17:44:46	SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.product_name, o.order_date FROM Customers c LEFT JOIN Orders o ON c.customer_id = o.customer_id UNION SELECT c.customer_id, c.customer_name, c.city, o.order_id, o.product_name, o.order_date FROM Customers c RIGHT JOIN Orders o ON c.customer_id = o.customer_id	
-- 5 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Customers
NATURAL JOIN Orders;
-- output
-- 17:44:46	SELECT *  FROM Customers NATURAL JOIN Orders LIMIT 0, 1000	
-- 4 row(s) returned	0.000 sec / 0.000 sec

