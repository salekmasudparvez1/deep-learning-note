USE practice_one;

CREATE TABLE temp_1 (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(150),
    age TINYINT
);

CREATE INDEX idx_email ON temp_1 (email);

SELECT * FROM employees WHERE email = 'parvez@gmail.com';

INSERT INTO
    temp_1 (id, name, email, age)
VALUES (
        1,
        'Parvez',
        'parvez@gmail.com',
        23
    ),
    (
        2,
        'Rahim',
        'rahim@gmail.com',
        25
    ),
    (
        3,
        'Karim',
        'karim@gmail.com',
        28
    ),
    (
        4,
        'Hasan',
        'hasan@gmail.com',
        22
    ),
    (
        5,
        'Sakib',
        'sakib@gmail.com',
        30
    ),
    (
        6,
        'Nayeem',
        'nayeem@gmail.com',
        24
    ),
    (
        7,
        'Rakib',
        'rakib@gmail.com',
        27
    ),
    (
        8,
        'Fahim',
        'fahim@gmail.com',
        21
    ),
    (
        9,
        'Tanvir',
        'tanvir@gmail.com',
        26
    ),
    (
        10,
        'Jahid',
        'jahid@gmail.com',
        32
    );

--  view parts start

CREATE VIEW senior_employs AS
SELECT id, name, email, age
FROM temp_1
WHERE
    age > 25;

CREATE VIEW employee_public AS SELECT id, name, email FROM temp_1;

SELECT * FROM senior_employs;

UPDATE temp_1 SET age = 29 WHERE id = 1;

SELECT * FROM senior_employs;

SHOW FULL TABLES WHERE Table_Type = 'VIEW';

--  update view
CREATE OR REPLACE VIEW senior_employs AS
SELECT id, name, age, email
FROM temp_1
WHERE
    age > 24;

SELECT * FROM senior_employs;