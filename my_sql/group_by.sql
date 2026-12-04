USE practice_one;

SELECT Department, SUM(Age) FROM employees GROUP BY Department;