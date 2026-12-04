/*
-----------------------------------
Name : Salek Masud Parvez,
Email : salekmasudparvez@gmail.com
------------------------------------
*/
/*
-----------------------------------
Question 1 : Explain the difference between Primary Key and Foreign Key in SQL.
Answer : The difference between Primary Key and FOREIGN KEY IN SQL given bellow :
1. Primary key mean that the column or group of column are containing unique data in column-
Foreign key mean that the column or group of column are creating relation between one or multiple tables
2. Primary key is uniquely identify key anther side foreign key is a primary key of another table
3. Primary key can not be null on the other hand foreign key can be null
4. Primary key contain UNIQUE and NOT NULL constraint on the other hand foreign key can be duplicated
5. Primary key can not be deleted from parent table but foreign key can be deleted from child key
------------------------------------
*/
/*
-----------------------------------
Question 2 : What is a Self Join? Provide an example using the employees table to list employees who share the same manager ID, showing only their first names and manager IDs.
Answer : Self join in SQL means when a table need to join with itself to compare rows it called self join .
Example :
SELECT e1.first_name, e1.manager_id
FROM
employees AS e1
JOIN employees AS e2 ON e1.manager_id = e2.manager_id
AND e1.employee_id < e2.employee_id;
------------------------------------
*/
/*
-----------------------------------
Question 3 : 

CREATE a TABLE OF Employees which has the following fields:
Employee_Id 
First Name 
Last Name
DATE OF Birth 
Department Id 
Salary

Create a table Projects with the following fields:	
Project ID
Project Name
Start Date
End Date
Budget


Create a table Employee_Projects with the following fields:
Employee ID	
Project ID

Ensure that each employee can work on multiple projects and a project can have multiple employees.
------------------------------------
*/
-- Answer:
USE practice_one;

DROP TABLE IF EXISTS employee_projects;

DROP TABLE IF EXISTS employees;

DROP TABLE IF EXISTS project;

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    date_of_birth DATE NOT NULL,
    department_id INT NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    CONSTRAINT pk_employee_id PRIMARY KEY (employee_id),
    CONSTRAINT fk_department_id FOREIGN KEY (department_id) REFERENCES department (id)
);

CREATE TABLE project (
    project_id INT AUTO_INCREMENT,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget DECIMAL(10, 2) NOT NULL,
    CONSTRAINT pk_project_id PRIMARY KEY (project_id)
);

CREATE TABLE employee_projects (
    employee_id INT NOT NULL,
    project_id INT NOT NULL,
    CONSTRAINT pk_employee_projects PRIMARY KEY (employee_id, project_id),
    CONSTRAINT fk_employee_id FOREIGN KEY (employee_id) REFERENCES employees (employee_id),
    CONSTRAINT fk_project_id FOREIGN KEY (project_id) REFERENCES project (project_id)
);
/*
-----------------------------------
Question 4 : Using the dummydb, write an SQL query to get the third-highest salary in the employees table.
------------------------------------
*/

USE dummydb;

WITH
    rank_employee_desc AS (
        SELECT *, DENSE_RANK() OVER (
                ORDER BY salary DESC
            ) AS rank_salary
        FROM employees
    )
SELECT *
FROM rank_employee_desc
WHERE
    rank_salary = 3;

/*
-----------------------------------
Question 5 : Write a query to show the department names and the number of employees in each department.
------------------------------------
*/
SHOW TABLES;

SELECT * FROM departments;

SELECT
    COALESCE(
        d.department_name,
        'No Department'
    ) AS department_name,
    COUNT(*) AS total_employees
FROM employees AS e
    LEFT JOIN departments AS d ON e.department_id = d.department_id
GROUP BY
    e.department_id,
    d.department_name;

/*
-----------------------------------
Question 6 : Illustrate INNER JOIN, LEFT JOIN, RIGHT JOIN, and CROSS JOIN with examples using the employees and departments tables..
------------------------------------
i). Inner join means combine two table based on common columns ;
Example: 
SELECT * FROM employees INNER JOIN departments USING (department_id);

ii). LEFT JOIN means combines two tables where returns all the rows of left table and only the matching rows from right table . if the right table has no value there will be NULL ;
Example: 
SELECT * FROM employees LEFT JOIN departments USING (department_id);
iii). RIGHT JOIN means combines two tables where returns all the rows of right table and only the matching rows from left table . if the left table has no value there will be NULL ;
Example: 
SELECT * FROM employees RIGHT JOIN departments USING (department_id);

iv). CROSS JOIN means combine every rows from one table and every rows from another table.
Example: 
SELECT * FROM employees AS e CROSS JOIN departments AS d;
*/

/*
-----------------------------------
Question 7 : What is a Common Table Expression (CTE)? Write an example query using CTE to show the names of employees whose salary is higher than the average salary.
ANSWER : CTE is a temporary result set in sql which can be reference using single query
------------------------------------
*/
WITH
    avg_employee_salary AS (
        SELECT AVG(salary) AS avg_salary
        FROM employees
    )
SELECT first_name, last_name
FROM employees
WHERE
    salary > (
        SELECT avg_salary
        FROM avg_employee_salary
    );
/*
-----------------------------------
Question 8 : Write a query to display the names of employees who earn a salary less than the employee "Steven King".
------------------------------------
*/

WITH
    steven_salary AS (
        SELECT salary AS steven_salary_value
        FROM employees
        WHERE
            CONCAT(first_name, ' ', last_name) LIKE '%Steven King%'
    )
SELECT *
FROM employees
WHERE
    salary < (
        SELECT steven_salary_value
        FROM steven_salary
    );

/*
-----------------------------------
Question 9 :Write a query to find the department names and the names of the managers for each department.
------------------------------------
*/
SHOW TABLES;

WITH
    manager_info AS (
        SELECT department_name, manager_id
        FROM departments
        WHERE
            manager_id IS NOT NULL
    )
SELECT d.department_name, CONCAT(
        e.first_name, ' ', e.last_name
    ) AS manager_name
FROM manager_info AS d
    JOIN employees AS e ON d.manager_id = e.employee_id;

/*
-----------------------------------
Question 10 : Write a query to display the names of all cities where departments are located.
------------------------------------
*/
SELECT DISTINCT
    l.city
FROM departments AS d
    JOIN locations AS l ON d.location_id = l.location_id;