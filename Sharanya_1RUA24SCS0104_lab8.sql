CREATE DATABASE CompanyDB;
-- output
-- 16:51:40	CREATE DATABASE CompanyDB	1 row(s) affected	0.016 sec

USE CompanyDB;
-- output
-- 16:51:40	USE CompanyDB	0 row(s) affected	0.000 sec

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY AUTO_INCREMENT,
    EmpName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);
-- output
-- 16:51:40	CREATE TABLE Employees (     
-- EmpID INT PRIMARY KEY AUTO_INCREMENT,     
-- EmpName VARCHAR(50),     
-- Department VARCHAR(50),     Salary DECIMAL(10,2) )	0 row(s) affected	0.031 sec

INSERT INTO Employees (EmpName, Department, Salary) VALUES
('John', 'IT', 55000),
('Alice', 'HR', 48000),
('Bob', 'Finance', 60000);
-- output
-- 16:51:40	INSERT INTO Employees (EmpName, Department, Salary) 
-- VALUES ('John', 'IT', 55000), 
-- ('Alice', 'HR', 48000), 
-- ('Bob', 'Finance', 60000)	3 row(s) affected Records: 3  Duplicates: 0  Warnings: 0	0.016 sec

DELIMITER //
CREATE PROCEDURE DisplayEmployees()
BEGIN SELECT * FROM Employees;
END //
DELIMITER ;
-- output
-- 16:51:40	CREATE PROCEDURE DisplayEmployees() BEGIN SELECT * FROM Employees; 
-- END	0 row(s) affected	0.015 sec

CALL DisplayEmployees();
-- output
-- 16:51:40	   CALL DisplayEmployees()	3 row(s) returned	0.000 sec / 0.000 sec

DELIMITER //
CREATE PROCEDURE AddEmployee(
    IN p_name VARCHAR(50),
    IN p_dept VARCHAR(50),
    IN p_salary DECIMAL(10,2)
)
BEGIN INSERT INTO Employees (EmpName, Department, Salary) VALUES (p_name, p_dept, p_salary);
END //
DELIMITER ;
-- output
-- 16:51:40	CREATE PROCEDURE AddEmployee(     
-- IN p_name VARCHAR(50),     
-- IN p_dept VARCHAR(50),     
-- IN p_salary DECIMAL(10,2) ) 
-- BEGIN INSERT INTO Employees (EmpName, Department, Salary) 
-- VALUES (p_name, p_dept, p_salary); END	0 row(s) affected	0.015 sec

CALL AddEmployee('David', 'Marketing', 52000);
-- output
-- 16:51:40	 CALL AddEmployee('David', 'Marketing', 52000)	1 row(s) affected	0.000 sec

SELECT * FROM Employees;
-- output
-- 16:51:40	SELECT * FROM Employees LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

DELIMITER //
CREATE PROCEDURE UpdateSalary(
    IN p_empid INT,
    IN p_salary DECIMAL(10,2)
)
BEGIN UPDATE Employees SET Salary = p_salary WHERE EmpID = p_empid;
END //
DELIMITER ;
-- output
-- 16:51:40	CREATE PROCEDURE UpdateSalary(    
--  IN p_empid INT,    
--  IN p_salary DECIMAL(10,2) ) BEGIN UPDATE Employees SET Salary = p_salary WHERE EmpID = p_empid; 
-- END	0 row(s) affected	0.000 sec

CALL UpdateSalary(2, 50000);
-- output
-- 16:51:40	  CALL UpdateSalary(2, 50000)	1 row(s) affected	0.000 sec

SELECT * FROM Employees;
-- output
-- 16:51:40	SELECT * FROM Employees LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

DELIMITER //
CREATE PROCEDURE RemoveEmployee( IN p_empid INT)
BEGIN DELETE FROM Employees WHERE EmpID = p_empid;
END //
DELIMITER ;
-- output
-- 16:51:40	CREATE PROCEDURE RemoveEmployee( IN p_empid INT) BEGIN DELETE FROM Employees 
-- WHERE EmpID = p_empid; END	0 row(s) affected	0.016 sec

CALL RemoveEmployee(3);
-- output
-- 16:51:40	  CALL RemoveEmployee(3)	1 row(s) affected	0.000 sec

SELECT * FROM Employees;
-- output
-- 16:51:40	 SELECT * FROM Employees LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec
