DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    manager_id INT,
    department VARCHAR(30),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(1, 'Arun', NULL, 'IT', 90000),
(2, 'Priya', 1, 'IT', 60000),
(3, 'Rahul', 1, 'IT', 55000),
(4, 'Sneha', 2, 'HR', 45000),
(5, 'Kiran', 2, 'HR', 40000),
(6, 'Meera', 3, 'Sales', 50000),
(7, 'Vikram', 3, 'Sales', 48000),
(8, 'Anu', 1, 'Finance', 52000);

-- manager_id refers to another employee's emp_id.
-- Arun has no manager, so manager_id is NULL.
