SELECT
    USER() AS `Current_User`,
    @@hostname AS `Host_Name`,
    VERSION() AS `MySQL_Version`,
    NOW() AS `Current_Date_Time`;
-- output
-- 17:13:49	SELECT     USER() AS `Current_User`,     
-- @@hostname AS `Host_Name`,     
-- VERSION() AS `MySQL_Version`,     
-- NOW() AS `Current_Date_Time` LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

DROP database IF EXISTS Techsolutions;
CREATE DATABASE TechSolutions;
-- output
-- 17:13:49	CREATE DATABASE TechSolutions	1 row(s) affected	0.015 sec

USE TechSolutions;
-- output
-- 17:13:49	USE TechSolutions	0 row(s) affected	0.000 sec

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);
-- output
-- 17:13:49	CREATE TABLE Employees (     
-- EmployeeID INT PRIMARY KEY AUTO_INCREMENT,     
-- FirstName VARCHAR(50),     
-- LastName VARCHAR(50),     
-- Salary DECIMAL(10, 2),     
-- BirthDate DATE,    
--  HireDate DATE )	0 row(s) affected	0.016 sec


INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');
-- output
-- 17:13:49	INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) 
-- VALUES ('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'), ('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'), ('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'), ('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15')	4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.016 sec


CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
-- output
-- 17:13:49	CREATE TABLE Orders (     
-- OrderID INT PRIMARY KEY AUTO_INCREMENT,     
-- OrderDate DATE,     
-- TotalAmount DECIMAL(10, 2),    
--  EmployeeID INT,     
-- FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) )	0 row(s) affected	0.031 sec


INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
-- output
-- 17:13:49	INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) 
-- VALUES ('2024-07-15', 250.00, 1), ('2024-08-10', 175.50, 2), ('2024-09-01', 300.00, 3), ('2024-09-10', 450.75, 1), ('2024-08-25', 123.40, 4)	5 row(s) affected Records: 5  Duplicates: 0  Warnings: 0	0.000 sec


SELECT * FROM Employees;
-- output
-- 17:13:49	SELECT * FROM Employees LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT FirstName, LastName, Salary, ROUND(Salary) AS Rounded_Salary
FROM Employees;
-- output
-- 17:13:49	SELECT FirstName, LastName, Salary, ROUND(Salary) AS Rounded_Salary FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT FirstName, LastName, Salary, ABS(Salary) AS Absolute_Salary
FROM Employees;
-- output
-- 17:13:49	SELECT FirstName, LastName, Salary, ABS(Salary) AS Absolute_Salary FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT OrderID, TotalAmount, CEIL(TotalAmount) AS Ceiling_Amount
FROM Orders;
-- output
-- 17:13:49	SELECT OrderID, TotalAmount, CEIL(TotalAmount) AS Ceiling_Amount FROM Orders 
-- LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

SELECT COUNT(*) AS Total_Employees FROM Employees;
-- output
-- 17:13:49	SELECT COUNT(*) AS Total_Employees FROM Employees 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT SUM(Salary) AS Total_Salary_Expense FROM Employees;
-- output 
-- 17:13:49	SELECT SUM(Salary) AS Total_Salary_Expense FROM Employees 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT AVG(TotalAmount) AS Avg_Order_Amount FROM Orders;
-- output
-- 17:13:49	SELECT AVG(TotalAmount) AS Avg_Order_Amount FROM Orders 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT FirstName, UPPER(FirstName) AS Upper_Name, LOWER(FirstName) AS Lower_Name
FROM Employees;
-- output
-- 17:13:49	SELECT FirstName, UPPER(FirstName) AS Upper_Name, LOWER(FirstName) AS Lower_Name FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT CONCAT(FirstName, ' ', LastName) AS Full_Name FROM Employees;
-- output
-- 17:13:49	SELECT CONCAT(FirstName, ' ', LastName) AS Full_Name FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT FirstName, SUBSTRING(FirstName, 1, 3) AS First3Chars FROM Employees;
-- output
-- 17:13:49	SELECT FirstName, SUBSTRING(FirstName, 1, 3) AS First3Chars FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT CAST('2024-12-31' AS DATE) AS Converted_Date;
-- output
-- 17:13:49	SELECT CAST('2024-12-31' AS DATE) AS Converted_Date 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT NOW() AS 'Current_Timestamp';
-- output
-- 17:13:49	SELECT NOW() AS 'Current_Timestamp' 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT OrderID, OrderDate, YEAR(OrderDate) AS Order_Year FROM Orders;
-- output
-- 17:13:49	SELECT OrderID, OrderDate, YEAR(OrderDate) AS Order_Year FROM Orders 
-- LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

SELECT OrderID, OrderDate, DATE_ADD(OrderDate, INTERVAL 3 MONTH) AS New_OrderDate FROM Orders;
-- output
-- 17:13:49	SELECT OrderID, OrderDate, DATE_ADD(OrderDate, INTERVAL 3 MONTH) AS New_OrderDate FROM Orders 
-- LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

SELECT OrderID, OrderDate, DATEDIFF(NOW(), OrderDate) AS Days_Since_Order FROM Orders;
-- output
-- 17:13:49	SELECT OrderID, OrderDate, DATEDIFF(NOW(), OrderDate) AS Days_Since_Order FROM Orders 
-- LIMIT 0, 1000	5 row(s) returned	0.016 sec / 0.000 sec

