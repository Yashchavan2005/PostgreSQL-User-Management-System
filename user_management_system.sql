/*
=========================================================
PROJECT NAME : PostgreSQL User Management System
DATABASE     : yashdb
AUTHOR       : Yash Chavan
DATE         : 13-12-2026
=========================================================

DESCRIPTION:
This project demonstrates basic PostgreSQL operations
using a User Management System.

CONCEPTS USED:
1. Database Creation
2. Sequence Creation
3. Table Creation
4. INSERT Operation
5. UPDATE Operation
6. SELECT Operation
7. WHERE Clause
8. ORDER BY Clause
9. LIKE Operator
10. DELETE Operation

=========================================================
*/


-- STEP 01: Create Database

CREATE DATABASE yashdb;


-- STEP 02: Drop Existing Table

DROP TABLE IF EXISTS users CASCADE;


-- STEP 03: Drop Existing Sequence

DROP SEQUENCE IF EXISTS users_user_id_seq;


-- STEP 04: Create Sequence

CREATE SEQUENCE users_user_id_seq
START WITH 1
INCREMENT BY 1;


-- STEP 05: Create Users Table

CREATE TABLE users (

    user_id INT PRIMARY KEY
    DEFAULT nextval('users_user_id_seq'),

    username VARCHAR(50) NOT NULL,

    email VARCHAR(100) NOT NULL,

    age INT,

    city VARCHAR(50)

);


-- STEP 06: Insert Sample Records

INSERT INTO users (username, email, age, city)
VALUES
('Rajesh', 'rajesh@gmail.com', 25, 'Mumbai'),
('Kunal', 'kunal@gmail.com', 28, 'Pune'),
('Sonali', 'sonali@yahoo.com', 30, 'Nashik');


-- STEP 07: Display All User Records

SELECT * FROM users;


-- STEP 08: Update Username

UPDATE users
SET username = 'Rajesh Kumar'
WHERE user_id = 1;


-- STEP 09: Update City

UPDATE users
SET city = 'Mumbai'
WHERE username = 'Kunal';


-- STEP 10: Display Specific Columns

SELECT username, email, city
FROM users;


-- STEP 11: Update Age

UPDATE users
SET age = 26
WHERE username = 'Rajesh Kumar';


-- STEP 12: Display Records in Ascending Order

SELECT *
FROM users
ORDER BY username ASC;


-- STEP 13: Update City Based on Age

UPDATE users
SET city = 'Pune'
WHERE age >= 30;


-- STEP 14: Update Multiple Columns

UPDATE users
SET age = 29,
    city = 'Mumbai'
WHERE user_id = 2;


-- STEP 15: Increase Age of Gmail Users

UPDATE users
SET age = age + 1
WHERE email LIKE '%@gmail.com';


-- STEP 16: Display Gmail Users

SELECT *
FROM users
WHERE email LIKE '%@gmail.com';


-- STEP 17: Display Records in Descending Order

SELECT *
FROM users
ORDER BY username DESC;


-- STEP 18: Display Final User Records

SELECT * FROM users;


-- STEP 19: Display Records by User ID

SELECT *
FROM users
ORDER BY user_id ASC;


-- STEP 20: Delete User Record

DELETE FROM users
WHERE user_id = 5;


-- STEP 21: Verify Final Records

SELECT * FROM users;
