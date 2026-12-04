USE practice_one;

SELECT "TOTAL ROW", COUNT(*) FROM employees;

SELECT *
FROM employees
WHERE
    salary > (
        SELECT AVG(salary)
        FROM employees
    );