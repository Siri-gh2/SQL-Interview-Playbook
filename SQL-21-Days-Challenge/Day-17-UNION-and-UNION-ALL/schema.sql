-- Day 17: UNION and UNION ALL
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    city VARCHAR(30),
    department VARCHAR(30)
);

INSERT INTO employees VALUES
(1, 'Arun', 'Hyderabad', 'IT'),
(2, 'Priya', 'Vizag', 'HR'),
(3, 'Rahul', 'Chennai', 'IT'),
(4, 'Sneha', 'Hyderabad', 'Sales'),
(5, 'Kiran', 'Vizag', 'HR');

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30)
);

INSERT INTO customers VALUES
(101, 'Ravi', 'Vizag'),
(102, 'Meera', 'Bangalore'),
(103, 'Anu', 'Hyderabad'),
(104, 'Vikram', 'Chennai'),
(105, 'Divya', 'Vizag');

-- Quick checks
SELECT * FROM employees;
SELECT * FROM customers;
