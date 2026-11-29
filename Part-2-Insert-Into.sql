-- SQL PRACTICE ASSIGNMENT 3
-- PART 2: INSERT INTO (Q11-Q15)

-- Q11: Insert records into courses
USE assignment3_q01;

INSERT INTO courses VALUES
(101, 'Python Programming', 6, 25000.00),
(102, 'Data Science', 8, 35000.00),
(103, 'Machine Learning', 10, 45000.00);

-- Q12: Insert records into patients
USE assignment3_q02;

INSERT INTO patients VALUES
(201, 'Arun Kumar', 35, 'Male', 'Chennai'),
(202, 'Priya Sharma', 29, 'Female', 'Coimbatore'),
(203, 'Karthik Raj', 42, 'Male', 'Madurai');

-- Q13: Insert records into employees
USE assignment3_q03;

INSERT INTO employees VALUES
(301, 'Meena Krishnan', 'HR', 42000.00),
(302, 'Rahul Kumar', 'IT', 58000.00),
(303, 'Divya Raj', 'Finance', 51000.00);

-- Q14: Insert records into bank_accounts
USE assignment3_q06;

INSERT INTO bank_accounts
(account_id, customer_name, account_number, balance)
VALUES
(401, 'Suresh Kumar', 'ACC10001', 25000.00),
(402, 'Anitha Devi', 'ACC10002', 45000.00),
(403, 'Mohan Raj', 'ACC10003', 18000.00);

-- Q15: Insert records into students, courses and enrollments
USE assignment3_q10;

INSERT INTO students VALUES
(501, 'Arun Prakash', 'arun@example.com', 20),
(502, 'Kavya Devi', 'kavya@example.com', 19),
(503, 'Rohit Kumar', 'rohit@example.com', 21);

INSERT INTO courses VALUES
(601, 'Python Programming', 6),
(602, 'Data Science', 8);

INSERT INTO enrollments VALUES
(701, 501, 601, 'Active'),
(702, 502, 601, 'Active'),
(703, 503, 602, 'Active');