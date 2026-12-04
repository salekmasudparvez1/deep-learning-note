/*
--------------------------------
Name : Salek Masud Parvez,
Email : salekmasudparvez@gmail.com
----------------------------------
*/
-- ANSWER_NUMBER_1 :

USE practice_one

DROP TABLE IF EXISTS students;

DROP TABLE IF EXISTS student_library;

DROP TABLE IF EXISTS fees;

CREATE TABLE students (
    id INT AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL,
    email VARCHAR(100),
    department_name VARCHAR(20),
    CONSTRAINT pk_student_id PRIMARY KEY (id),
    CONSTRAINT uq_student_email UNIQUE (email)
);

CREATE TABLE student_library (
    id INT AUTO_INCREMENT,
    student_id INT NOT NULL,
    book_name VARCHAR(20),
    book_issue_date DATE NOT NULL,
    return_date DATE NULL,
    book_status VARCHAR(10) NOT NULL,
    CONSTRAINT pk_student_library_id PRIMARY KEY (id),
    CONSTRAINT fk_student_id FOREIGN KEY (student_id) REFERENCES students (id),
    CONSTRAINT chk_student_book_status CHECK (
        book_status IN (
            'ISSUED',
            'OVERDUE',
            'RETURNED'
        )
    )
);

CREATE TABLE fees (
    id INT AUTO_INCREMENT,
    student_id INT NOT NULL,
    fees_type VARCHAR(10) NOT NULL,
    fees_amount DECIMAL(10, 2) NOT NULL,
    payment_status VARCHAR(10) NOT NULL,
    payment_date DATE NULL,
    CONSTRAINT pk_student_fees_id PRIMARY KEY (id),
    CONSTRAINT fk_fees_student_id FOREIGN KEY (student_id) REFERENCES students (id),
    CONSTRAINT chk_fees_type CHECK (
        fees_type IN (
            'ACADEMIC',
            'SPORTS',
            'CULTURAL',
            'LABS',
            'EXAMS',
            'TUITION'
        )
    ),
    CONSTRAINT chk_student_fees_type CHECK (
        payment_status IN ('PENDING', 'PAID', 'OVERDUE')
    ),
    CONSTRAINT chk_fees_amount CHECK (fees_amount >= 0)
);
-- ANSWER_NUMBER_2 : HAVE ALREADY ADDED PROPER CONSTRAINT WITH 1 NO. ANSWER
-- ANSWER_NUMBER_3 :

/* 
Different between Data and Information :
- Data is a collection of fact like any text ,any images , any symbols etc . Information is a collection of fact which has a context.
- Normally data is unorganized . Information is organized
- Data is independent . Information depends on Data.
- Data is not sufficient for any decision make . Information is sufficient for any decision make .
*/
-- ANSWER_NUMBER_4 :
/* Use SET SQL_SAFE_UPDATES when in MySQL, Update and Delete query wasn’t executing . It is generally use for unsafe UPDATE AND DELETE operations. */
INSERT INTO
    students (name, email, department_name)
VALUES (
        'Salek Masud Parvez',
        'salekmasudparvez1@gmail.com',
        'sociology'
    );

SET SQL_SAFE_UPDATES = 0;

UPDATE students
SET
    email = 'salekmasudparvez@gmail.com'
WHERE
    name LIKE "%salek masud parvez%";

SET SQL_SAFE_UPDATES = 1;

SELECT * FROM students WHERE name LIKE "%parvez%";

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    EmployeeID INT AUTO_INCREMENT,
    FirstName VARCHAR(20) NOT NULL,
    LastName VARCHAR(20) NOT NULL,
    Age INT NOT NULL,
    Department VARCHAR(20) NOT NULL,
    CONSTRAINT fk_employee_id PRIMARY KEY (EmployeeID),
    CONSTRAINT chk_age_positive CHECK (Age > 0),
    CONSTRAINT chk_age_adult CHECK (Age > 18)
);

INSERT INTO
    employees (
        FirstName,
        LastName,
        Age,
        Department
    )
VALUES ('John', 'Doe', 28, 'Sales'),
    (
        'Jane',
        'Smith',
        32,
        'Marketing'
    ),
    (
        'Michael',
        'Johnson',
        35,
        'Finance'
    ),
    ('Sarah', 'Brown', 30, 'HR'),
    (
        'William',
        'Davis',
        25,
        'Engineering'
    ),
    (
        'Emily',
        'Wilson',
        28,
        'Sales'
    ),
    (
        'Robert',
        'Lee',
        33,
        'Marketing'
    ),
    (
        'Laura',
        'Hall',
        29,
        'Finance'
    ),
    ('Thomas', 'White', 31, 'HR'),
    (
        'Olivia',
        'Clark',
        27,
        'Engineering'
    );
-- ANSWER_NUMBER_5 :
SELECT DISTINCT Department FROM employees;

-- ANSWER_NUMBER_6
SELECT LastName FROM employees ORDER BY Age DESC;
-- ANSWER_NUMBER_7
SELECT LastName
FROM employees
WHERE (Age > 30)
    AND LOWER(Department) = LOWER("Marketing");
-- ANSWER_NUMBER_8
SELECT * FROM employees;
-- ANSWER_NUMBER_9
SELECT *
FROM employees
WHERE
    FirstName LIKE "%SON%"
    OR LastName LIKE "%SON%";
-- ANSWER_NUMBER_9
SELECT *
FROM employees
WHERE
    LOWER(Department) = LOWER('Engineering')