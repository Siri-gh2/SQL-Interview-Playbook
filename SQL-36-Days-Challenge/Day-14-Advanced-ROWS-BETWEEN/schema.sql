DROP TABLE IF EXISTS employee_sales;

CREATE TABLE employee_sales (
    sale_id INT PRIMARY KEY,
    employee VARCHAR(50),
    department VARCHAR(30),
    sale_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO employee_sales VALUES
(1, 'Ravi', 'IT', '2026-03-01', 100),
(2, 'Ravi', 'IT', '2026-03-02', 150),
(3, 'Ravi', 'IT', '2026-03-03', 200),
(4, 'Ravi', 'IT', '2026-03-04', 120),
(5, 'Priya', 'HR', '2026-03-01', 180),
(6, 'Priya', 'HR', '2026-03-02', 220),
(7, 'Priya', 'HR', '2026-03-03', 160),
(8, 'Priya', 'HR', '2026-03-04', 240);
