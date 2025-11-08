DROP DATABASE IF EXISTS HospitalDB;
-- output
-- 17:00:37	DROP DATABASE IF EXISTS HospitalDB	2 row(s) affected	0.063 sec

CREATE DATABASE HospitalDB;
-- output
-- 17:00:37	CREATE DATABASE HospitalDB	1 row(s) affected	0.000 sec

USE HospitalDB;
-- output
-- 17:00:37	USE HospitalDB	0 row(s) affected	0.000 sec

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);
-- output
-- 17:00:37	CREATE TABLE Patients (     
-- patient_id INT PRIMARY KEY AUTO_INCREMENT,     
-- patient_name VARCHAR(50),     age INT,     gender VARCHAR(10) )	0 row(s) affected	0.031 sec

CREATE TABLE Visits (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    visit_date DATE,
    doctor_id INT,
    diagnosis VARCHAR(100),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);
-- output
-- 17:00:37	CREATE TABLE Visits (     
-- visit_id INT PRIMARY KEY AUTO_INCREMENT,     
-- patient_id INT,    
--  visit_date DATE,     
-- doctor_id INT,     
-- diagnosis VARCHAR(100),     
-- treatment_cost DECIMAL(10,2),     
-- FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) )	0 row(s) affected	0.063 sec

INSERT INTO Patients (patient_name, age, gender) VALUES
('Ravi Kumar', 32, 'Male'),
('Sneha Patel', 27, 'Female'),
('Amit Sharma', 45, 'Male'),
('Priya Nair', 30, 'Female'),
('Rahul Das', 40, 'Male');
-- output
-- 17:00:37	INSERT INTO Patients (patient_name, age, gender) 
-- VALUES ('Ravi Kumar', 32, 'Male'), 
-- ('Sneha Patel', 27, 'Female'), 
-- ('Amit Sharma', 45, 'Male'), 
-- ('Priya Nair', 30, 'Female'), 
-- ('Rahul Das', 40, 'Male')	5 row(s) affected Records: 5  Duplicates: 0  Warnings: 0	0.000 sec

INSERT INTO Visits (patient_id, visit_date, doctor_id, diagnosis, treatment_cost) VALUES
(1, '2024-05-10', 101, 'Fever', 150.00),
(2, '2024-05-11', 102, 'Cold', 120.00),
(3, '2024-05-12', 103, 'Fracture', 800.00),
(4, '2024-05-13', 104, 'Allergy', 250.00),
(5, '2024-05-14', 101, 'Fever', 180.00),
(2, '2024-05-15', 102, 'Fever', 210.00),
(3, '2024-05-16', 103, 'Fracture', 900.00),
(1, '2024-05-17', 105, 'Cold', 130.00),
(4, '2024-05-18', 104, 'Allergy', 260.00),
(5, '2024-05-19', 101, 'Diabetes', 500.00);
-- output
-- 17:00:38	INSERT INTO Visits (patient_id, visit_date, doctor_id, diagnosis, treatment_cost) 
-- VALUES (1, '2024-05-10', 101, 'Fever', 150.00), 
-- (2, '2024-05-11', 102, 'Cold', 120.00), 
-- (3, '2024-05-12', 103, 'Fracture', 800.00), 
-- (4, '2024-05-13', 104, 'Allergy', 250.00), 
-- (5, '2024-05-14', 101, 'Fever', 180.00), 
-- (2, '2024-05-15', 102, 'Fever', 210.00), 
-- (3, '2024-05-16', 103, 'Fracture', 900.00), 
-- (1, '2024-05-17', 105, 'Cold', 130.00), 
-- (4, '2024-05-18', 104, 'Allergy', 260.00), 
-- (5, '2024-05-19', 101, 'Diabetes', 500.00)	
-- 10 row(s) affected Records: 10  Duplicates: 0  Warnings: 0	0.015 sec

SELECT diagnosis, AVG(treatment_cost) AS avg_cost FROM Visits GROUP BY diagnosis;
-- output
-- 17:00:38	SELECT diagnosis, AVG(treatment_cost) AS avg_cost FROM Visits 
-- GROUP BY diagnosis LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

SELECT diagnosis, AVG(treatment_cost) AS avg_cost FROM Visits GROUP BY diagnosis HAVING AVG(treatment_cost) > 200;
-- output
-- 17:00:38	SELECT diagnosis, AVG(treatment_cost) AS avg_cost FROM Visits 
-- GROUP BY diagnosis HAVING AVG(treatment_cost) > 200 
-- LIMIT 0, 1000	3 row(s) returned	0.000 sec / 0.000 sec

SELECT diagnosis, AVG(treatment_cost) AS avg_cost FROM Visits GROUP BY diagnosis ORDER BY avg_cost DESC;
-- output
-- 17:00:38	SELECT diagnosis, AVG(treatment_cost) AS avg_cost FROM Visits 
-- GROUP BY diagnosis ORDER BY avg_cost DESC LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec

CREATE INDEX idx_patient_id ON Visits(patient_id);
-- output
-- 17:00:38	CREATE INDEX idx_patient_id ON Visits(patient_id)	
-- 0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.047 sec

SHOW INDEX FROM Visits;
-- output
-- 17:00:38	SHOW INDEX FROM Visits	2 row(s) returned	0.016 sec / 0.000 sec

SELECT * FROM Visits WHERE patient_id = 3;
-- output
-- 17:00:38	SELECT * FROM Visits WHERE patient_id = 3 
-- LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec
