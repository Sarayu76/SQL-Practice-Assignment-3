-- Q36: INNER JOIN - Display Employee Names and Department Names

CREATE DATABASE IF NOT EXISTS assignment3_q36;
USE assignment3_q36;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department_id INT
);

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales');

INSERT INTO employees VALUES
(101, 'Arun', 1),
(102, 'Priya', 2),
(103, 'Karthik', 1),
(104, 'Meena', 3),
(105, 'Ravi', 2);


-- Q37: LEFT JOIN - Display All Customers and Their Order IDs

CREATE DATABASE IF NOT EXISTS assignment3_q37;
USE assignment3_q37;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO customers VALUES
(201, 'Arun'),
(202, 'Priya'),
(203, 'Meena'),
(204, 'Ravi');

INSERT INTO orders VALUES
(1001, 201, 2500.00),
(1002, 201, 3500.00),
(1003, 202, 4200.00),
(1004, 203, 1800.00);


-- Q38: GROUP BY and COUNT - Count Employees in Each Department

CREATE DATABASE IF NOT EXISTS assignment3_q38;
USE assignment3_q38;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50)
);

INSERT INTO employees VALUES
(301, 'Suresh', 'IT'),
(302, 'Divya', 'IT'),
(303, 'Ganesh', 'HR'),
(304, 'Kavya', 'Finance'),
(305, 'Manoj', 'IT');

SELECT
    department,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department;

-- Q39: GROUP BY, COUNT and HAVING

CREATE DATABASE IF NOT EXISTS assignment3_q39;
USE assignment3_q39;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50)
);

INSERT INTO employees VALUES
(401, 'Arun', 'IT'),
(402, 'Priya', 'IT'),
(403, 'Ravi', 'IT'),
(404, 'Meena', 'HR'),
(405, 'Karthik', 'Finance'),
(406, 'Divya', 'HR');

SELECT
    department,
    COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;

-- Q40: GROUP BY and SUM - Total Sales Per Product

CREATE DATABASE IF NOT EXISTS assignment3_q40;
USE assignment3_q40;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    amount DECIMAL(10,2)
);

INSERT INTO sales VALUES
(501, 'Laptop', 50000.00),
(502, 'Mouse', 1200.00),
(503, 'Laptop', 55000.00),
(504, 'Keyboard', 2500.00),
(505, 'Mouse', 1500.00);

SELECT
    product_name,
    SUM(amount) AS total_sales
FROM sales
GROUP BY product_name;

-- Q41: GROUP BY, AVG and HAVING

CREATE DATABASE IF NOT EXISTS assignment3_q41;
USE assignment3_q41;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);

INSERT INTO employees VALUES
(601, 'Arun', 'IT', 70000.00),
(602, 'Priya', 'IT', 80000.00),
(603, 'Ravi', 'HR', 50000.00),
(604, 'Meena', 'HR', 55000.00),
(605, 'Karthik', 'Finance', 75000.00),
(606, 'Divya', 'Finance', 65000.00);

SELECT
    department,
    AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;

-- Q42: RIGHT JOIN - Display All Departments and Employees

CREATE DATABASE IF NOT EXISTS assignment3_q42;
USE assignment3_q42;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

INSERT INTO employees VALUES
(701, 'Anitha', 1),
(702, 'Bala', 2),
(703, 'Deepak', 1),
(704, 'Kavya', 3);

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales');

SELECT
    departments.department_name,
    employees.employee_name
FROM employees
RIGHT JOIN departments
ON employees.department_id = departments.department_id;

-- Q43: LEFT JOIN, COUNT and SUM - Customer Order Summary

CREATE DATABASE IF NOT EXISTS assignment3_q43;
USE assignment3_q43;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO customers VALUES
(801, 'Arun'),
(802, 'Priya'),
(803, 'Meena'),
(804, 'Ravi');

INSERT INTO orders VALUES
(8011, 801, 2500.00),
(8012, 801, 3500.00),
(8013, 802, 4200.00),
(8014, 803, 1800.00);

SELECT
    customers.customer_name,
    COUNT(orders.order_id) AS order_count,
    COALESCE(SUM(orders.amount), 0.00) AS total_spending
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, customers.customer_name;


-- Q44: INNER JOIN, GROUP BY, SUM and HAVING

CREATE DATABASE IF NOT EXISTS assignment3_q44;
USE assignment3_q44;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department_id INT
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    employee_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO employees VALUES
(901, 'Arun', 1),
(902, 'Priya', 1),
(903, 'Ravi', 2),
(904, 'Meena', 2),
(905, 'Karthik', 3);

INSERT INTO departments VALUES
(1, 'IT'),
(2, 'Sales'),
(3, 'Finance');

INSERT INTO sales VALUES
(9001, 901, 30000.00),
(9002, 902, 28000.00),
(9003, 903, 20000.00),
(9004, 904, 25000.00),
(9005, 905, 60000.00);

SELECT
    departments.department_name,
    SUM(sales.amount) AS total_sales
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id
INNER JOIN sales
ON employees.employee_id = sales.employee_id
GROUP BY departments.department_id, departments.department_name
HAVING SUM(sales.amount) > 50000;

-- Q45: FULL JOIN Equivalent Using LEFT JOIN and RIGHT JOIN

CREATE DATABASE IF NOT EXISTS assignment3_q45;
USE assignment3_q45;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2)
);

INSERT INTO customers VALUES
(1001, 'Arun'),
(1002, 'Priya'),
(1003, 'Meena'),
(1004, 'Ravi');

INSERT INTO orders VALUES
(10001, 1001, 3000.00),
(10002, 1002, 4000.00),
(10003, 1005, 2500.00),
(10004, 1002, 1500.00);

SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.amount
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id

UNION

SELECT
    customers.customer_id,
    customers.customer_name,
    orders.order_id,
    orders.amount
FROM customers
RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;