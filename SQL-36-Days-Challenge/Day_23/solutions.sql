-- Day 23 reference solutions | MySQL 8.0+
CREATE DATABASE IF NOT EXISTS sql_day23;
USE sql_day23;

-- Q1
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50),
    duration INT,
    fee DECIMAL(10,2)
);

-- Q2
ALTER TABLE courses
ADD course_level VARCHAR(20);

-- Q3
ALTER TABLE courses
MODIFY course_name VARCHAR(100);

-- Q4
ALTER TABLE courses
DROP COLUMN course_level;

-- Q5
INSERT INTO courses (course_id, course_name, duration, fee)
VALUES
(101, 'SQL', 30, 4999.00),
(102, 'Python', 45, 5999.00),
(103, 'Java', 60, 6999.00);

-- Q6
UPDATE courses
SET fee = 5499.00
WHERE course_id = 101;

-- Q7
DELETE FROM courses
WHERE course_id = 103;

-- Q8
TRUNCATE TABLE courses;
