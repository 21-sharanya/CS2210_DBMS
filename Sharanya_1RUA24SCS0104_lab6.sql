CREATE DATABASE HospitalDB;
-- output
-- 16:26:53	CREATE DATABASE HospitalDB	1 row(s) affected	0.015 sec

USE HospitalDB;
-- output
-- 16:26:53	USE HospitalDB	0 row(s) affected	0.000 sec

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(10)
);
-- output
-- 16:26:53	CREATE TABLE Patients (    
-- patient_id INT PRIMARY KEY,     
-- patient_name VARCHAR(100),     
-- age INT,     gender VARCHAR(10) )	0 row(s) affected	0.032 sec

CREATE TABLE Visits (
    visit_id INT PRIMARY KEY,
    patient_id INT,
    visit_date DATE,
    doctor_id INT,
    diagnosis VARCHAR(100),
    treatment_cost DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) );
    -- output
    -- 16:26:53	CREATE TABLE Visits (     
    -- visit_id INT PRIMARY KEY,     
    -- patient_id INT,     
    -- visit_date DATE,     
    -- doctor_id INT,     
    -- diagnosis VARCHAR(100),     
    -- treatment_cost DECIMAL(10,2),     
    -- FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) )	0 row(s) affected	0.078 sec

INSERT INTO Patients (patient_id, patient_name, age, gender) VALUES
(1, 'Amit Sharma', 30, 'Male'),
(2, 'Priya Patel', 45, 'Female'),
(3, 'Rahul Verma', 25, 'Male'),
(4, 'Sneha Rao', 35, 'Female');
-- output
-- 16:26:53	INSERT INTO Patients (patient_id, patient_name, age, gender) 
-- VALUES (1, 'Amit Sharma', 30, 'Male'), 
-- (2, 'Priya Patel', 45, 'Female'), 
-- (3, 'Rahul Verma', 25, 'Male'), 
-- (4, 'Sneha Rao', 35, 'Female')	
-- 4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.015 sec

INSERT INTO Visits (visit_id, patient_id, visit_date, doctor_id, diagnosis, treatment_cost) VALUES
(101, 1, '2025-10-01', 201, 'Flu', 150.00),
(102, 2, '2025-10-03', 202, 'Fever', 250.00),
(103, 3, '2025-10-04', 201, 'Flu', 180.00),
(104, 1, '2025-10-05', 203, 'Infection', 300.00),
(105, 4, '2025-10-06', 202, 'Fever', 400.00),
(106, 2, '2025-10-07', 201, 'Allergy', 120.00);
-- output
-- 16:26:53	INSERT INTO Visits (visit_id, patient_id, visit_date, doctor_id, diagnosis, treatment_cost) 
-- VALUES (101, 1, '2025-10-01', 201, 'Flu', 150.00), 
-- (102, 2, '2025-10-03', 202, 'Fever', 250.00), 
-- (103, 3, '2025-10-04', 201, 'Flu', 180.00), 
-- (104, 1, '2025-10-05', 203, 'Infection', 300.00), 
-- (105, 4, '2025-10-06', 202, 'Fever', 400.00), 
-- (106, 2, '2025-10-07', 201, 'Allergy', 120.00)	
-- 6 row(s) affected Records: 6  Duplicates: 0  Warnings: 0	0.000 sec

SELECT diagnosis,
AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis;
-- output
-- 16:26:53	SELECT     diagnosis,     AVG(treatment_cost) AS avg_treatment_cost FROM Visits 
-- GROUP BY diagnosis LIMIT 0, 1000	4 row(s) returned	0.016 sec / 0.000 sec

SELECT diagnosis,
AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis
HAVING AVG(treatment_cost) > 200;
-- output
-- 16:26:53	SELECT     diagnosis,     AVG(treatment_cost) AS avg_treatment_cost FROM Visits 
-- GROUP BY diagnosis HAVING AVG(treatment_cost) > 200
-- LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec

SELECT diagnosis,
AVG(treatment_cost) AS avg_treatment_cost
FROM Visits
GROUP BY diagnosis
ORDER BY avg_treatment_cost DESC;
-- output
-- 16:26:53	SELECT     diagnosis,     AVG(treatment_cost) AS avg_treatment_cost FROM Visits 
-- GROUP BY diagnosis ORDER BY avg_treatment_cost DESC 
-- LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec

CREATE INDEX idx_patient_id ON Visits(patient_id);
-- output
-- 16:26:53	CREATE INDEX idx_patient_id ON Visits(patient_id)	
-- 0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.062 sec

SELECT
v.visit_id, v.visit_date, v.doctor_id, v.diagnosis, v.treatment_cost,
p.patient_name
FROM Visits v
JOIN Patients p ON v.patient_id = p.patient_id
WHERE v.patient_id = 2;
-- output
-- 16:26:53	SELECT     v.visit_id, v.visit_date, v.doctor_id, v.diagnosis, v.treatment_cost,    
-- p.patient_name FROM Visits v JOIN Patients p ON v.patient_id = p.patient_id 
-- WHERE v.patient_id = 2 LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec

