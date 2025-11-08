CREATE DATABASE SchoolDB;
-- output
-- 16:41:09	CREATE DATABASE SchoolDB	1 row(s) affected	0.016 sec

USE SchoolDB;
-- output
-- 16:41:09	USE SchoolDB	0 row(s) affected	0.000 sec

CREATE TABLE Students (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentName VARCHAR(50),
    Age INT,
    Marks DECIMAL(5,2)
);
-- output
-- 16:41:09	CREATE TABLE Students (     
-- StudentID INT PRIMARY KEY AUTO_INCREMENT,     
-- StudentName VARCHAR(50),     Age INT,     Marks DECIMAL(5,2) )	0 row(s) affected	0.031 sec


CREATE TABLE StudentLogs (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    ActionType VARCHAR(50),
    ActionDate DATETIME,
    Description VARCHAR(200)
);
-- output
-- 16:41:09	CREATE TABLE StudentLogs (     
-- LogID INT PRIMARY KEY AUTO_INCREMENT,     
-- ActionType VARCHAR(50),     
-- ActionDate DATETIME,     Description VARCHAR(200) )	0 row(s) affected	0.031 sec

DELIMITER //
CREATE TRIGGER before_student_insert
BEFORE INSERT ON Students
FOR EACH ROW
BEGIN IF NEW.Marks > 100 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Error: Marks cannot be greater than 100.';
END IF;
END //
DELIMITER ;
-- output
-- 16:41:09	CREATE TRIGGER before_student_insert BEFORE INSERT ON Students FOR EACH ROW BEGIN 
-- IF NEW.Marks > 100 THEN SIGNAL SQLSTATE '45000' 
-- SET MESSAGE_TEXT = 'Error: Marks cannot be greater than 100.'; 
-- END IF; END	0 row(s) affected	0.016 sec

DELIMITER //
CREATE TRIGGER after_student_insert
AFTER INSERT ON Students
FOR EACH ROW
BEGIN INSERT INTO StudentLogs (ActionType, ActionDate, Description)
VALUES ('INSERT', NOW(), CONCAT('New student added: ', NEW.StudentName, ', Marks: ', NEW.Marks));
END //
DELIMITER ;
-- output
-- 16:41:09	CREATE TRIGGER after_student_insert AFTER INSERT ON Students FOR EACH ROW BEGIN 
-- INSERT INTO StudentLogs (ActionType, ActionDate, Description) 
-- VALUES ('INSERT', NOW(), CONCAT('New student added: ', NEW.StudentName, ', Marks: ', NEW.Marks)); 
-- END	0 row(s) affected	0.000 sec

DELIMITER //
CREATE TRIGGER after_student_update
AFTER UPDATE ON Students
FOR EACH ROW
BEGIN IF OLD.Marks <> NEW.Marks THEN
INSERT INTO StudentLogs (ActionType, ActionDate, Description)
VALUES ('UPDATE', NOW(), CONCAT('Marks updated for ', NEW.StudentName,' from ', OLD.Marks, ' to ', NEW.Marks));
END IF;
END //
DELIMITER ;
-- output
-- 16:41:09	CREATE TRIGGER after_student_update AFTER UPDATE ON Students 
-- FOR EACH ROW BEGIN IF OLD.Marks <> NEW.Marks THEN INSERT INTO StudentLogs 
-- (ActionType, ActionDate, Description) 
-- VALUES ('UPDATE', NOW(), CONCAT('Marks updated for ', NEW.StudentName,' from ', OLD.Marks, ' to ', NEW.Marks)); 
-- END IF; END	0 row(s) affected	0.000 sec

DELIMITER //
CREATE TRIGGER after_student_delete
AFTER DELETE ON Students
FOR EACH ROW BEGIN INSERT INTO StudentLogs (ActionType, ActionDate, Description)
VALUES ('DELETE', NOW(), CONCAT('Student deleted: ', OLD.StudentName, ', Marks were ', OLD.Marks));
END //
DELIMITER ;
-- output
-- 16:41:09	CREATE TRIGGER after_student_delete AFTER DELETE ON Students FOR EACH ROW
--  BEGIN INSERT INTO StudentLogs (ActionType, ActionDate, Description) 
-- VALUES ('DELETE', NOW(), CONCAT('Student deleted: ', OLD.StudentName, ', Marks were ', OLD.Marks)); 
-- END	0 row(s) affected	0.015 sec

