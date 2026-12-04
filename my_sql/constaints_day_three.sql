USE practice_one;

SELECT * FROM employee;

/* 
So Lets Go start Happy Coding yoo !!
DROP IF available the TABLE one
*/
DROP TABLE IF EXISTS employees;

DROP TABLE IF EXISTS employee_audit;

DROP TABLE IF EXISTS departments;

SHOW ENGINES;

SELECT @ @default_storage_engine;

CREATE TABLE departments (
    department_id INT AUTO_INCREMENT,
    department_code VARCHAR(10) NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    CONSTRAINT pk_department_id PRIMARY KEY (department_id),
    CONSTRAINT uk_department_code UNIQUE (department_code)
) ENGINE = InnoDB;

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT,
    department_id INT NOT NULL,
    email VARCHAR(225) NOT NULL,
    employee_status VARCHAR(20) NOT NULL,
    salary DECIMAL(12, 2) NOT NULL,
    hourly_rate DECIMAL(8, 2) NOT NULL,
    hire_date DATE NOT NULL,
    termination_date DATE NULL,
    metadata JSON NULL,
    CONSTRAINT pk_employ_id PRIMARY KEY (employee_id),
    CONSTRAINT fk_department_id FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT uq_employees_email UNIQUE (email),
    CONSTRAINT chk_employee_status CHECK (
        employee_status IN (
            'ACTIVE',
            'SUSPENDED',
            'PROBATION',
            'TERMINATED'
        )
    ),
    CONSTRAINT chk_employee_salary_positive CHECK (salary > 0.00),
    CONSTRAINT chk_hourly_rate_required CHECK (
        (
            employee_status = 'ACTIVE'
            AND salary >= 30000.00
        )
        OR (
            hourly_rate IS NOT NULL
            AND hourly_rate > 0.00
        )
    ),
    CONSTRAINT chk_employee_email_formate CHECK (email LIKE '%@enterprise.com')
);

CREATE TABLE employee_audit (
    audit_id INT AUTO_INCREMENT,
    employee_id INT NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    CONSTRAINT pk_employee_audit PRIMARY KEY (audit_id),
    CONSTRAINT fk_audit_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE
) ENGINE = InnoDB;

INSERT INTO
    departments (
        department_code,
        department_name
    )
VALUES ('HR', 'Human Resources'),
    (
        'IT',
        'Information Technology'
    ),
    ('FIN', 'Finance'),
    ('MKT', 'Marketing'),
    ('SALES', 'Sales'),
    ('OPS', 'Operations'),
    ('ENG', 'Engineering'),
    ('LEGAL', 'Legal Affairs'),
    ('SUP', 'Customer Support'),
    (
        'RND',
        'Research and Development'
    );

INSERT INTO
    employees (
        department_id,
        email,
        employee_status,
        salary,
        hourly_rate,
        hire_date,
        termination_date,
        metadata
    )
WITH RECURSIVE
    employee_numbers AS (
        SELECT 1 AS n
        UNION ALL
        SELECT n + 1
        FROM employee_numbers
        WHERE
            n < 500
    )
SELECT
    1 + MOD(n - 1, 10),
    CONCAT(
        'employee',
        LPAD(n, 4, '0'),
        '@enterprise.com'
    ),
    CASE MOD(n, 4)
        WHEN 0 THEN 'ACTIVE'
        WHEN 1 THEN 'PROBATION'
        WHEN 2 THEN 'SUSPENDED'
        WHEN 3 THEN 'TERMINATED'
    END,
    30000 + MOD(n * 137, 70000),
    150 + MOD(n * 13, 850),
    DATE_ADD(
        '2018-01-01',
        INTERVAL MOD(n * 17, 2500) DAY
    ),
    CASE
        WHEN MOD(n, 4) = 3 THEN DATE_ADD(
            DATE_ADD(
                '2018-01-01',
                INTERVAL MOD(n * 17, 2500) DAY
            ),
            INTERVAL(30 + MOD(n, 500)) DAY
        )
        ELSE NULL
    END,
    JSON_OBJECT(
        'employee_number',
        n,
        'office',
        CONCAT('Office-', MOD(n, 15) + 1),
        'remote',
        MOD(n, 2) = 0,
        'experience_years',
        MOD(n, 15) + 1,
        'level',
        CASE
            WHEN n <= 100 THEN 'Junior'
            WHEN n <= 300 THEN 'Mid'
            ELSE 'Senior'
        END
    )
FROM employee_numbers;

INSERT INTO
    departments (
        department_code,
        department_name
    )
VALUES (10067, 'BIOLOGY-02');

/*Some necessary thing*/
SELECT 'total_employees', COUNT(*)
FROM employees
UNION ALL
SELECT 'total_department', COUNT(*)
FROM departments
UNION ALL
SELECT 'totat_audit', COUNT(*)
FROM employee_audit