-- Day 23 practice setup | MySQL 8.0+
-- WARNING: Drops and recreates the courses practice table.

CREATE DATABASE IF NOT EXISTS sql_day23;
USE sql_day23;

DROP TABLE IF EXISTS courses;

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    duration INT,
    fee DECIMAL(10,2)
);

INSERT INTO courses (course_id, course_name, duration, fee)
VALUES
(101, 'SQL', 30, 4999.00),
(102, 'Python', 45, 5999.00),
(103, 'Java', 60, 6999.00);

SELECT * FROM courses;
