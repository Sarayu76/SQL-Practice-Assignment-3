CREATE DATABASE IF NOT EXISTS assignment3_q16;
USE assignment3_q16;

CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    status VARCHAR(20)
);

INSERT INTO employees VALUES
(101, 'Arun', 'IT', 'Active'),
(102, 'Priya', 'HR', 'Inactive'),
(103, 'Karthik', 'Finance', 'Active'),
(104, 'Meena', 'IT', 'Active'),
(105, 'Rahul', 'Sales', 'Inactive');

-- Q16: Find Active Employees
SELECT employee_id, employee_name, department
FROM employees
WHERE status = 'Active';