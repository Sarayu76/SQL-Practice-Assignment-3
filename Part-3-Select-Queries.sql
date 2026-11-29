-- SQL PRACTICE ASSIGNMENT 3
-- PART 3: SELECT QUERIES (Q16-Q25)

-- Q16: Display active employees
USE assignment3_q16;

SELECT *
FROM employees
WHERE status = 'Active';

-- Q17: Display employees in IT or Finance
USE assignment3_q17;

SELECT *
FROM employees
WHERE department IN ('IT', 'Finance');

-- Q18: Display products priced between 1000 and 5000
USE assignment3_q18;

SELECT *
FROM products
WHERE price BETWEEN 1000 AND 5000;

-- Q19: Display customers whose names start with A
USE assignment3_q19;

SELECT *
FROM customers
WHERE customer_name LIKE 'A%';

-- Q20: Employees in IT or Finance with salary between 50000 and 80000
USE assignment3_q20;

SELECT *
FROM employees
WHERE department IN ('IT', 'Finance')
AND salary BETWEEN 50000 AND 80000;

-- Q21: Products in Laptop or Mobile categories with Pro in the name
USE assignment3_q21;

SELECT *
FROM products
WHERE category IN ('Laptop', 'Mobile')
AND product_name LIKE '%Pro%';

-- Q22: Orders placed in 2025 with amount between 2000 and 10000
USE assignment3_q22;

SELECT *
FROM orders
WHERE order_year = 2025
AND total_amount BETWEEN 2000 AND 10000;

-- Q23: Customers in Chennai or Coimbatore whose names end with a
USE assignment3_q23;

SELECT *
FROM customers
WHERE city IN ('Chennai', 'Coimbatore')
AND customer_name LIKE '%a';

-- Q24: Employees in selected departments with 3–8 years of experience
-- and names containing the letter a
USE assignment3_q24;

SELECT *
FROM employees
WHERE department IN ('IT', 'Data Science', 'Engineering')
AND experience BETWEEN 3 AND 8
AND employee_name LIKE '%a%';

-- Q25: Promotional products
USE assignment3_q25;

SELECT *
FROM products
WHERE category IN ('Electronics', 'Accessories', 'Computer')
AND price BETWEEN 2000 AND 50000
AND (product_name LIKE 'Smart%' OR product_name LIKE 'Pro%');