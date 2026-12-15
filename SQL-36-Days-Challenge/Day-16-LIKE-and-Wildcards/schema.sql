DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    email VARCHAR(100),
    city VARCHAR(30),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Arun', 'IT', 'arun@gmail.com', 'Hyderabad', 60000),
(2, 'Priya', 'HR', 'priya@yahoo.com', 'Vizag', 45000),
(3, 'Rahul', 'IT', 'rahul@gmail.com', 'Chennai', 55000),
(4, 'Sneha', 'Sales', 'sneha@outlook.com', 'Hyderabad', 50000),
(5, 'Kiran', 'HR', 'kiran@gmail.com', 'Vizag', 40000),
(6, 'Meera', 'Finance', 'meera@yahoo.com', 'Bangalore', 65000),
(7, 'Anu', 'IT', 'anu@gmail.com', 'Chennai', 48000),
(8, 'Vikram', 'Sales', 'vikram@outlook.com', 'Hyderabad', 70000),
(9, 'Ravi', 'Finance', 'ravi@gmail.com', 'Vizag', 52000),
(10, 'Ananya', 'HR', 'ananya@yahoo.com', 'Bangalore', 47000);
