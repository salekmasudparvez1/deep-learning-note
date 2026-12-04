DROP DATABASE IF EXISTS practice_one ;
CREATE DATABASE practice_one 
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

DROP USER IF EXISTS 'practice_one_user'@'%';
CREATE USER 'practice_one_user'@'%'
 IDENTIFIED BY 'password';
GRANT SELECT, UPDATE , DELETE, DROP, CREATE, ALTER, INDEX , REFERENCES 
ON `practice_one`.* TO 'practice_one_user'@'%';

FLUSH PRIVILEGES;