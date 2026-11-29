CREATE DATABASE IF NOT EXISTS assignment3_q26;
USE assignment3_q26;

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT,
    city VARCHAR(50),
    contact_number VARCHAR(15)
);

INSERT INTO patients VALUES
(1001, 'Arun Kumar', 35, 'Chennai', '9876543210'),
(1002, 'Priya Devi', 29, 'Coimbatore', '9876543211'),
(1003, 'Karthik Raj', 42, 'Madurai', '9876543200'),
(1004, 'Meena Sharma', 31, 'Salem', '9876543213'),
(1005, 'Suresh Kumar', 48, 'Trichy', '9876543214');

-- Q26: Correct Patient Contact Number
UPDATE patients
SET contact_number = '9876543212'
WHERE patient_id = 1003;

SELECT * FROM patients;

-- Q27: Update Employee Department

CREATE DATABASE IF NOT EXISTS assignment3_q27;
USE assignment3_q27;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50)
);

INSERT INTO employees VALUES
(2001, 'Ravi Kumar', 'Support'),
(2002, 'Anitha Raj', 'IT'),
(2003, 'Suresh Babu', 'Support'),
(2004, 'Priya Sharma', 'HR'),
(2005, 'Kavin Raj', 'Support'),
(2006, 'Divya Devi', 'Finance');


-- Q28: Increase Product Price

CREATE DATABASE IF NOT EXISTS assignment3_q28;
USE assignment3_q28;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock INT
);

INSERT INTO products VALUES
(3001, 'Aspire 5 Laptop', 'Laptop', 55000.00, 12),
(3002, 'Galaxy Tab', 'Tablet', 28000.00, 20),
(3003, 'IdeaPad Slim', 'Laptop', 62000.00, 10),
(3004, 'Wireless Mouse', 'Accessories', 900.00, 45),
(3005, 'VivoBook 15', 'Laptop', 58000.00, 15),
(3006, 'USB Keyboard', 'Accessories', 1200.00, 30);

-- Q29: Update Delivery Charges

CREATE DATABASE IF NOT EXISTS assignment3_q29;
USE assignment3_q29;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_amount DECIMAL(10,2),
    delivery_charge DECIMAL(10,2),
    order_status VARCHAR(30)
);

INSERT INTO orders VALUES
(4001, 'Arun Kumar', 850.00, 50.00, 'Confirmed'),
(4002, 'Priya Devi', 1500.00, 50.00, 'Confirmed'),
(4003, 'Karthik Raj', 3200.00, 50.00, 'Shipped'),
(4004, 'Meena Sharma', 6200.00, 0.00, 'Confirmed'),
(4005, 'Suresh Kumar', 5000.00, 50.00, 'Processing'),
(4006, 'Divya Raj', 750.00, 50.00, 'Confirmed');

-- Q30: Upgrade Customer Membership

CREATE DATABASE IF NOT EXISTS assignment3_q30;
USE assignment3_q30;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    membership VARCHAR(30),
    total_spent DECIMAL(12,2),
    discount_percentage DECIMAL(5,2)
);

-- Q31: Update Library Book Availability

CREATE DATABASE IF NOT EXISTS assignment3_q31;
USE assignment3_q31;

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    book_title VARCHAR(100),
    category VARCHAR(50),
    available_copies INT,
    shelf_no VARCHAR(20)
);

INSERT INTO books VALUES
(6001, 'Python Basics', 'Programming', 0, 'S101'),
(6002, 'World History', 'History', 3, 'S205'),
(6003, 'SQL Fundamentals', 'Database', 0, 'S102'),
(6004, 'Operating Systems', 'Programming', 0, 'S103'),
(6005, 'Indian Economy', 'Economics', 2, 'S301'),
(6006, 'Database Design', 'Database', 0, 'S104'),
(6007, 'Java Programming', 'Programming', 0, 'S105');

-- Q32: Update Employee Bonus

CREATE DATABASE IF NOT EXISTS assignment3_q32;
USE assignment3_q32;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    experience_years INT,
    salary DECIMAL(10,2),
    bonus DECIMAL(10,2)
);

INSERT INTO employees VALUES
(7001, 'Hari Prasad', 'Development', 2, 45000.00, 0.00),
(7002, 'Nisha Kumar', 'Testing', 3, 48000.00, 0.00),
(7003, 'Sanjay Raj', 'Development', 5, 62000.00, 0.00),
(7004, 'Lakshmi Devi', 'HR', 7, 55000.00, 0.00),
(7005, 'Vignesh Kumar', 'Testing', 6, 58000.00, 0.00),
(7006, 'Deepa Sharma', 'Finance', 4, 52000.00, 0.00),
(7007, 'Arun Raj', 'Development', 8, 70000.00, 0.00);

-- Q33: Update Flight Status

CREATE DATABASE IF NOT EXISTS assignment3_q33;
USE assignment3_q33;

CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(20),
    source_city VARCHAR(50),
    destination_city VARCHAR(50),
    flight_status VARCHAR(30),
    departure_time TIME
);

INSERT INTO flights VALUES
(8001, 'AI201', 'Chennai', 'Delhi', 'Scheduled', '08:30:00'),
(8002, '6E405', 'Coimbatore', 'Mumbai', 'Scheduled', '10:15:00'),
(8003, 'SG312', 'Madurai', 'Chennai', 'Scheduled', '11:45:00'),
(8004, 'AI510', 'Chennai', 'Bengaluru', 'Boarding', '13:00:00'),
(8005, '6E720', 'Coimbatore', 'Hyderabad', 'Scheduled', '15:30:00'),
(8006, 'SG450', 'Trichy', 'Delhi', 'Scheduled', '17:00:00'),
(8007, 'AI620', 'Chennai', 'Kolkata', 'Scheduled', '19:15:00');

-- Q34: Update Employee Designation and Salary

CREATE DATABASE IF NOT EXISTS assignment3_q34;
USE assignment3_q34;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    designation VARCHAR(50),
    experience_years INT,
    salary DECIMAL(10,2),
    department VARCHAR(50)
);

INSERT INTO employees VALUES
(9001, 'Manoj Kumar', 'Software Engineer', 6, 65000.00, 'Development'),
(9002, 'Priya Raj', 'Software Engineer', 3, 52000.00, 'Development'),
(9003, 'Sandeep Kumar', 'Senior Software Engineer', 7, 78000.00, 'Development'),
(9004, 'Kavitha Devi', 'Software Engineer', 5, 60000.00, 'Testing'),
(9005, 'Rahul Sharma', 'Technical Lead', 9, 95000.00, 'Development'),
(9006, 'Divya Kumar', 'Software Engineer', 8, 72000.00, 'Development'),
(9007, 'Arun Raj', 'Software Engineer', 4, 58000.00, 'Testing');


-- Q35: Update Product Stock and Status

CREATE DATABASE IF NOT EXISTS assignment3_q35;
USE assignment3_q35;

CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    stock_quantity INT,
    status VARCHAR(30),
    price DECIMAL(10,2)
);

INSERT INTO inventory VALUES
(10001, 'Bluetooth Speaker', 'Electronics', 6, 'Low Stock', 3200.00),
(10002, 'Office Chair', 'Furniture', 5, 'Low Stock', 6500.00),
(10003, 'Wireless Earbuds', 'Electronics', 8, 'Low Stock', 2800.00),
(10004, 'Laptop Bag', 'Accessories', 15, 'In Stock', 1800.00),
(10005, 'USB Hub', 'Accessories', 4, 'Low Stock', 1200.00),
(10006, 'Study Table', 'Furniture', 7, 'Low Stock', 7500.00),
(10007, 'Smart Watch', 'Electronics', 9, 'Low Stock', 5500.00);