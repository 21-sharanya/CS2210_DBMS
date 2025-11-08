DROP DATABASE IF EXISTS LibraryDB;
-- ouput 
-- 16:58:37	DROP DATABASE IF EXISTS LibraryDB	2 row(s) affected	0.079 sec

CREATE DATABASE LibraryDB;
-- output
-- 16:58:48	CREATE DATABASE LibraryDB	1 row(s) affected	0.016 sec


USE LibraryDB;
-- output
-- 16:58:53	USE LibraryDB	0 row(s) affected	0.000 sec

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author VARCHAR(50),
    published_year YEAR,
    available_copies INT,
    total_copies INT,
    genre VARCHAR(50),
    ISBN VARCHAR(20)
);
-- output
-- 16:59:03	CREATE TABLE Books (     
-- book_id INT PRIMARY KEY AUTO_INCREMENT,     
-- title VARCHAR(100),     
-- author VARCHAR(50),     
-- published_year YEAR,    
-- available_copies INT,    
--  total_copies INT,     
-- genre VARCHAR(50),     
-- ISBN VARCHAR(20) )	0 row(s) affected	0.031 sec


CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    membership_date DATE,
    membership_type VARCHAR(20),
    email VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(100)
);
-- output
-- 16:59:09	CREATE TABLE Members (     
-- member_id INT PRIMARY KEY AUTO_INCREMENT,     
-- first_name VARCHAR(50),     
-- last_name VARCHAR(50),     
-- membership_date DATE,     
-- membership_type VARCHAR(20),     
-- email VARCHAR(100),     
-- phone_number VARCHAR(20),     
-- address VARCHAR(100) )	0 row(s) affected	0.031 sec


SHOW TABLES;
-- output
-- 16:59:15	SHOW TABLES	2 row(s) returned	0.000 sec / 0.000 sec

ALTER TABLE Books ;
-- output
-- 16:59:20	ALTER TABLE Books	0 row(s) affected	0.000 sec

SHOW CREATE TABLE Books ; 
-- output
-- 16:59:29	SHOW CREATE TABLE Books	1 row(s) returned	0.000 sec / 0.000 sec

INSERT INTO Books (title, author, published_year, available_copies, total_copies, genre, ISBN)
VALUES ('1984_The Black Swan', 'George Orwell', 1949, 4, 4, 'Dystopian', '978-0451524935');
-- output
-- 16:59:57	INSERT INTO Books (title, author, published_year, available_copies, total_copies, genre, ISBN) 
-- VALUES ('1984_The Black Swan', 'George Orwell', 1949, 4, 4, 'Dystopian', '978-0451524935')	1 row(s) affected	0.000 sec

SELECT * FROM Books;
-- Output
-- 17:00:10	SELECT * FROM Books LIMIT 0, 1000	1 row(s) returned	0.015 sec / 0.000 sec

INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
VALUES ('David', 'Lee', '2024-04-15', 'Platinum', 'david.lee@example.com', '9876543210', '123 Main St, City');
-- output
-- 17:00:53	INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address) 
-- VALUES ('David', 'Lee', '2024-04-15', 'Platinum', 'david.lee@example.com', '9876543210', '123 Main St, City')	1 row(s) affected	0.016 sec

INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
VALUES ('Emma', 'Wilson', '2024-05-22', 'Silver', 'emma.wilson@example.com', '9876543211', '456 Oak St, City');
-- output
-- 17:01:01	INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address) 
-- VALUES ('Emma', 'Wilson', '2024-05-22', 'Silver', 'emma.wilson@example.com', '9876543211', '456 Oak St, City')	1 row(s) affected	0.000 sec

SELECT * FROM Members;
-- output
-- 17:01:16	SELECT * FROM Members LIMIT 0, 1000	2 row(s) returned	0.000 sec / 0.000 sec

SELECT book_id, title FROM Books WHERE title = '1984_The Black Swan';
-- output
-- 17:01:23	SELECT book_id, title FROM Books WHERE title = '1984_The Black Swan' 
-- LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec

UPDATE Books
SET available_copies = available_copies + 2, 
total_copies = total_copies + 2
WHERE book_id = 1;
-- output
-- 17:01:29	UPDATE Books SET available_copies = available_copies + 2, total_copies = total_copies + 2 
-- WHERE book_id = 1	1 row(s) affected Rows matched: 1  Changed: 1  Warnings: 0	0.000 sec


