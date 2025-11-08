DROP DATABASE IF EXISTS OperatorLab;
CREATE DATABASE OperatorLab;
-- output 
-- 17:28:53	CREATE DATABASE OperatorLab	1 row(s) affected	0.000 sec

USE OperatorLab;
-- output
-- 17:28:53	USE OperatorLab	0 row(s) affected	0.000 sec

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10, 2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);
-- output
-- 	17:28:53	CREATE TABLE Employees (     
-- EmployeeID INT PRIMARY KEY,     
-- Name VARCHAR(50),     
-- Age INT,     
-- Salary DECIMAL(10, 2),     
-- Department VARCHAR(50),     
-- HireDate DATE,     
-- Address VARCHAR(100) )	0 row(s) affected	0.047 sec

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
-- output
-- 	17:28:53	CREATE TABLE Departments (     
-- DepartmentID INT PRIMARY KEY,     
-- DepartmentName VARCHAR(50),     
-- EmployeeID INT,     
-- FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID) )	0 row(s) affected	0.047 sec

CREATE TABLE Employees2022 (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);
-- output
-- 17:28:53	CREATE TABLE Employees2022 (     
-- EmployeeID INT PRIMARY KEY,     
-- Name VARCHAR(50),     
-- Age INT,     
-- Salary DECIMAL(10,2),     
-- Department VARCHAR(50),     
-- HireDate DATE,     
-- Address VARCHAR(100) )	0 row(s) affected	0.031 sec


CREATE TABLE Employees2023 (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);
-- output
-- 	17:28:53	CREATE TABLE Employees2023 (     
-- EmployeeID INT PRIMARY KEY,     
-- Name VARCHAR(50),     
-- Age INT,     
-- Salary DECIMAL(10,2),    
-- Department VARCHAR(50),    
-- HireDate DATE,     
-- Address VARCHAR(100) )	0 row(s) affected	0.032 sec

INSERT INTO Employees2022 (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(2001, 'Ashish', 28, 60000, 'IT', '2022-05-01', '123 Main St, New York'),
(2002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'),
(2003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles');
-- output
-- 17:28:53	INSERT INTO Employees2022 (EmployeeID, Name, Age, Salary, Department, HireDate, Address) 
-- VALUES (2001, 'Ashish', 28, 60000, 'IT', '2022-05-01', '123 Main St, New York'), 
-- (2002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'), 
-- (2003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles')	
-- 3 row(s) affected Records: 3  Duplicates: 0  Warnings: 0	0.015 sec

INSERT INTO Employees2023 (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(3001, 'Ashish', 29, 62000, 'IT', '2023-05-01', '123 Main St, New York'),
(3002, 'Binay', 46, 82000, 'HR', '2023-07-15', '456 Elm St, Chicago'),
(3003, 'Dhruv', 38, 75000, 'HR', '2023-10-30', '101 Pine St, New York');
-- output 
-- 17:28:53	INSERT INTO Employees2023 (EmployeeID, Name, Age, Salary, Department, HireDate, Address) 
-- VALUES (3001, 'Ashish', 29, 62000, 'IT', '2023-05-01', '123 Main St, New York'), 
-- (3002, 'Binay', 46, 82000, 'HR', '2023-07-15', '456 Elm St, Chicago'), 
-- (3003, 'Dhruv', 38, 75000, 'HR', '2023-10-30', '101 Pine St, New York')	
-- 3 row(s) affected Records: 3  Duplicates: 0  Warnings: 0	0.000 sec

INSERT INTO Employees (EmployeeID, Name, Age, Salary, Department, HireDate, Address) VALUES
(1001, 'Ashish', 28, 60000, 'IT', '2024-05-01', '123 Main St, New York'),
(1002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'),
(1003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles'),
(1004, 'Dhruv', 38, 75000, 'HR', '2021-10-30', '101 Pine St, New York');
-- output
-- 	17:28:53	INSERT INTO Employees (EmployeeID, Name, Age, Salary, Department, HireDate, Address) 
-- VALUES (1001, 'Ashish', 28, 60000, 'IT', '2024-05-01', '123 Main St, New York'), 
-- (1002, 'Binay', 45, 80000, 'HR', '2020-07-15', '456 Elm St, Chicago'), 
-- (1003, 'Charlie', 32, 55000, 'Finance', '2022-01-10', '789 Oak St, Los Angeles'), 
-- (1004, 'Dhruv', 38, 75000, 'HR', '2021-10-30', '101 Pine St, New York')	
-- 4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.016 sec

INSERT INTO Departments (DepartmentID, DepartmentName, EmployeeID) VALUES
(1, 'IT', 1001),
(2, 'HR', 1002),
(3, 'Finance', 1003);
-- output
-- 17:28:53	INSERT INTO Departments (DepartmentID, DepartmentName, EmployeeID) 
-- VALUES (1, 'IT', 1001), (2, 'HR', 1002), (3, 'Finance', 1003)	
-- 3 row(s) affected Records: 3  Duplicates: 0  Warnings: 0	0.015 sec

SELECT Name, Salary, Salary + (Salary * 0.10) AS Salary_With_Bonus FROM Employees;
-- output
-- 17:28:53	SELECT Name, Salary, Salary + (Salary * 0.10) AS Salary_With_Bonus FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT Name, Salary, Salary - (Salary * 0.15) AS Salary_After_Tax FROM Employees;
-- output
-- 17:28:53	SELECT Name, Salary, Salary - (Salary * 0.15) AS Salary_After_Tax FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec


SELECT Name, Salary, Salary * 12 AS Yearly_Salary FROM Employees;
-- output
-- 	17:28:53	SELECT Name, Salary, Salary * 12 AS Yearly_Salary FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec


SELECT Name, Age, MOD(Age, 5) AS Age_Remainder FROM Employees; 
-- output
-- 	17:28:53	SELECT Name, Age, MOD(Age, 5) AS Age_Remainder FROM Employees 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Employees WHERE Age > 30 AND Salary > 50000;
-- output
-- 	17:28:53	SELECT * FROM Employees WHERE Age > 30 AND Salary > 50000 
-- LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Employees WHERE Department = 'HR' OR Salary > 70000;
-- output
-- 17:28:53	SELECT * FROM Employees WHERE Department = 'HR' OR Salary > 70000 
-- LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec
	
SELECT * FROM Employees WHERE Address NOT LIKE '%New York%'; 
-- output
-- 	17:28:53	SELECT * FROM Employees WHERE Address NOT LIKE '%New York%' 
-- LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Employees WHERE Salary = 60000;
-- output
-- 	17:28:53	SELECT * FROM Employees WHERE Salary = 60000 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Employees WHERE Department <> 'IT';
-- output
-- 	
SELECT * FROM Employees WHERE Age < 25 AND Salary > 50000; 
-- output
-- 17:28:53	SELECT * FROM Employees WHERE Department <> 'IT' 
-- LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Employees WHERE Age BETWEEN 25 AND 35;
-- output
-- 17:28:53	SELECT * FROM Employees WHERE Age < 25 AND Salary > 50000 
-- LIMIT 0, 1000	0 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Employees WHERE Department IN ('HR', 'IT', 'Finance');
-- output
-- 17:28:53	SELECT * FROM Employees WHERE Department IN ('HR', 'IT', 'Finance') 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Employees WHERE Name LIKE 'A%';
-- output
-- 	17:28:53	SELECT * FROM Employees WHERE Name LIKE 'A%' 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT * FROM Employees WHERE Address IS NULL;
-- output
-- 	17:28:53	SELECT * FROM Employees WHERE Address IS NULL 
-- LIMIT 0, 1000	0 row(s) returned	0.000 sec / 0.000 sec

SELECT Name, Department FROM Employees2022 WHERE Department='HR'
UNION
SELECT Name, Department FROM Employees2023 WHERE Department='HR';
-- output
-- 17:28:53	SELECT Name, Department FROM Employees2022 WHERE Department='HR' UNION 
-- SELECT Name, Department FROM Employees2023 WHERE Department='HR'	
-- 2 row(s) returned	0.000 sec / 0.000 sec

SELECT e2022.Name, e2022.Department
FROM Employees2022 e2022
INNER JOIN Employees2023 e2023
ON e2022.Name = e2023.Name
WHERE e2022.Department='IT' AND e2023.Department='IT';
-- output
-- 17:28:53	SELECT e2022.Name, e2022.Department FROM Employees2022 e2022 INNER JOIN Employees2023 e2023 ON e2022.Name = e2023.Name 
-- WHERE e2022.Department='IT' AND e2023.Department='IT' 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

SELECT e2023.Name, e2023.Department
FROM Employees2023 e2023
LEFT JOIN Employees2022 e2022
ON e2023.Name = e2022.Name
WHERE e2022.Name IS NULL;
-- output
-- 17:28:53	SELECT e2023.Name, e2023.Department FROM Employees2023 e2023 LEFT JOIN Employees2022 e2022 ON e2023.Name = e2022.Name WHERE e2022.Name IS NULL 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec


