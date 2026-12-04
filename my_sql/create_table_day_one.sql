USE practice_one;

CREATE TABLE IF NOT EXISTS employee (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(30) NOT NULL,
    work_as VARCHAR(40) DEFAULT 'engineer'
) ;

INSERT INTO employee (name, work_as)
VALUES
    ('Parvez', 'AI Engineer'),
    ('Rahim', 'Software Engineer'),
    ('Karim', 'Web Developer'),
    ('Hasan', 'Data Analyst'),
    ('Sakib', 'ML Engineer');

SELECT * FROM employee;