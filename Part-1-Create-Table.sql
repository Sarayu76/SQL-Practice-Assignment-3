-- SQL PRACTICE ASSIGNMENT 3
-- PART 1: CREATE TABLE (Q1-Q10)

-- Q1: Create courses table
CREATE DATABASE IF NOT EXISTS assignment3_q01;
USE assignment3_q01;

CREATE TABLE courses (
    course_id INT,
    course_name VARCHAR(100),
    duration_months INT,
    course_fee DECIMAL(10,2)
);

-- Q2: Create patients table
CREATE DATABASE IF NOT EXISTS assignment3_q02;
USE assignment3_q02;

CREATE TABLE patients (
    patient_id INT,
    patient_name VARCHAR(100),
    age INT,
    gender VARCHAR(20),
    city VARCHAR(100)
);

-- Q3: Create employees table
CREATE DATABASE IF NOT EXISTS assignment3_q03;
USE assignment3_q03;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(100),
    salary DECIMAL(10,2)
);

-- Q4: Create products table
CREATE DATABASE IF NOT EXISTS assignment3_q04;
USE assignment3_q04;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10,2)
);

-- Q5: Create library_members table
CREATE DATABASE IF NOT EXISTS assignment3_q05;
USE assignment3_q05;

CREATE TABLE library_members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(15)
);

-- Q6: Create bank_accounts table
CREATE DATABASE IF NOT EXISTS assignment3_q06;
USE assignment3_q06;

CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(30) NOT NULL UNIQUE,
    balance DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'Active'
);

-- Q7: Create attendance table
CREATE DATABASE IF NOT EXISTS assignment3_q07;
USE assignment3_q07;

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_percentage DECIMAL(5,2)
        CHECK (attendance_percentage BETWEEN 0 AND 100),
    attendance_status VARCHAR(20) DEFAULT 'Present'
);

-- Q8: Create customers and orders tables
CREATE DATABASE IF NOT EXISTS assignment3_q08;
USE assignment3_q08;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_amount DECIMAL(10,2) CHECK (order_amount >= 0),
    order_status VARCHAR(30) DEFAULT 'Pending',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Q9: Create departments and employees tables
CREATE DATABASE IF NOT EXISTS assignment3_q09;
USE assignment3_q09;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    department_id INT,
    salary DECIMAL(10,2) CHECK (salary >= 0),
    employment_status VARCHAR(30) DEFAULT 'Active',
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Q10: Create students, courses and enrollments tables
CREATE DATABASE IF NOT EXISTS assignment3_q10;
USE assignment3_q10;

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    age INT CHECK (age >= 17)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    duration INT CHECK (duration > 0)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_status VARCHAR(30) DEFAULT 'Active',
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);