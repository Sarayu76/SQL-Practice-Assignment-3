-- Q36: INNER JOIN employees with departments
USE assignment3_q36;

SELECT
    employees.employee_name,
    departments.department_name
FROM employees
INNER JOIN departments
ON employees.department_id = departments.department_id;


-- Q37: LEFT JOIN customers with orders
USE assignment3_q37;

SELECT
    customers.customer_name,
    orders.order_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;