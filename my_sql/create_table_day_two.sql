-- SHOW DATABASES;
-- USE practice_one;
-- CREATE TABLE employee (
--     id INT PRIMARY KEY AUTO_INCREMENT,
--     name VARCHAR(30) NOT NULL,
--     work_as ENUM('doctor','engineer','admin') NOT NULL DEFAULT "engineer"
-- )
-- INSERT INTO employee (name,work_as)
-- VALUES
-- ('Sakin khan','admin'),
-- ('parvez','engineer');
SELECT * FROM employee;

/*update */
/*
Update has three steps:
step-1:define the data base 
step-2 : set values 
step-3 : conditions
*/
UPDATE employee
SET
    name = 'S M Parvez'
WHERE
    name = 'parvez'
    /*Delete */
    /*
    we use here 'FROM' before call table
    Delete has two steps:
    step-1:define the data base 
    step-2 : conditions
    */
DELETE FROM employee
WHERE
    id = 11;

/*
NOW WE WILL USE AFTER 
ALTER TABLE table_name
ADD column_name datatype;
IT HAS TWO STEPS : BUT IS NOT USE FROM
STEP 1 : DEFINE THE DATABASE 
STEP 2 : THE VALUES WANTED TO ADD
*/
ALTER TABLE employee ADD age INT NOT NULL DEFAULT 18;

ALTER TABLE employee ADD income INT NOT NULL;

CREATE TABLE post (
    id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    user_id INT,
    title VARCHAR(30) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES employee (id)
)
INSERT INTO
    post (user_id, title)
VALUES (13, 'hellor world');

SELECT id, user_id, title FROM post;

SELECT * FROM post;
-- ==========================================
-- 1. INNER JOIN
-- ==========================================
-- Returns ONLY matching records from both tables.
-- Employees without posts will NOT appear.

SELECT employee.name, post.title
FROM employee
    INNER JOIN post ON employee.id = post.user_id;

-- ==========================================
-- 2. LEFT JOIN (LEFT OUTER JOIN)
-- ==========================================
-- Returns ALL records from the LEFT table.
-- Here, employee is the LEFT table.
-- Employees without posts will appear with NULL.

SELECT employee.name, post.title
FROM employee
    LEFT JOIN post ON employee.id = post.user_id;

-- ==========================================
-- 3. RIGHT JOIN (RIGHT OUTER JOIN)
-- ==========================================
-- Returns ALL records from the RIGHT table.
-- Here, post is the RIGHT table.
-- Every post will appear, even without a matching employee.

SELECT employee.name, post.title
FROM employee
    RIGHT JOIN post ON employee.id = post.user_id;

-- ==========================================
-- 4. FULL OUTER JOIN
-- ==========================================
-- Returns ALL records from BOTH tables.
-- MySQL does NOT directly support FULL OUTER JOIN.
-- We simulate it using LEFT JOIN + RIGHT JOIN + UNION.

SELECT employee.name, post.title
FROM employee
    LEFT JOIN post ON employee.id = post.user_id
UNION
SELECT employee.name, post.title
FROM employee
    RIGHT JOIN post ON employee.id = post.user_id;

-- ==========================================
-- 5. CROSS JOIN
-- ==========================================
-- Returns every possible combination.
-- 3 employees x 2 posts = 6 rows.

SELECT employee.name, post.title FROM employee CROSS JOIN post;

-- ==========================================
-- 6. SELF JOIN
-- ==========================================
-- A table joins with ITSELF.
-- Example: Find employees and their managers.
-- Requires a manager_id column.

-- First, add manager_id (run only once).
ALTER TABLE employee ADD COLUMN manager_id INT NULL;

-- Set an example manager relationship.
-- Here employee 13 is the manager of employee 12.
UPDATE employee SET manager_id = 13 WHERE id = 12;

-- Join employee table with itself.
SELECT e.name AS employee_name, m.name AS manager_name
FROM employee AS e
    LEFT JOIN employee AS m ON e.manager_id = m.id;

SHOW TABLES;