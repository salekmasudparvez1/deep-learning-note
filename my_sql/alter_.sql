USE practice_one;

CREATE TABLE temp_1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(10) NOT NULL
);

-- 1. alter work for adding a column ;

INSERT INTO temp_1 (name, age) VALUES ('Karim', 17);

ALTER TABLE temp_1 ADD COLUMN age TINYINT UNSIGNED NOT NULL;

-- 2. ALTER work for drop a column
ALTER TABLE temp_1 DROP COLUMN age;

-- 3. Rename table
ALTER TABLE temp_1 RENAME TO temp_0;

ALTER TABLE temp_0 ADD COLUMN age TINYINT UNSIGNED NOT NULL;

-- 4. Rename column name
ALTER TABLE temp_0
CHANGE COLUMN age user_age TINYINT UNSIGNED NOT NULL DEFAULT 16;

-- 5. MODIFY column TYPE
ALTER TABLE temp_0 MODIFY COLUMN user_age INT NOT NULL DEFAULT 16;

SELECT * FROM temp_0;