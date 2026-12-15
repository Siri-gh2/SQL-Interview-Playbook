-- Main dataset for Questions 1–6 and 8
DROP TABLE IF EXISTS daily_sales;
CREATE TABLE daily_sales (
    sale_id INT PRIMARY KEY,
    sale_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO daily_sales VALUES
(1, '2026-02-01', 100),
(2, '2026-02-02', 120),
(3, '2026-02-03', 80),
(4, '2026-02-04', 150),
(5, '2026-02-05', 200),
(6, '2026-02-06', 170),
(7, '2026-02-07', 220),
(8, '2026-02-08', 190);

-- Separate dataset for Question 7
DROP TABLE IF EXISTS regional_sales;
CREATE TABLE regional_sales (
    sale_id INT PRIMARY KEY,
    region VARCHAR(20),
    sale_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO regional_sales VALUES
(1, 'North', '2026-02-01', 100),
(2, 'North', '2026-02-02', 200),
(3, 'North', '2026-02-03', 300),
(4, 'South', '2026-02-01', 150),
(5, 'South', '2026-02-02', 250),
(6, 'South', '2026-02-03', 350);
