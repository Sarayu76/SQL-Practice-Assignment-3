USE assignment3_q01;

INSERT INTO courses
(course_id, course_name, duration_months, course_fee)
VALUES
(101, 'Python Programming', 6, 25000.00),
(102, 'Data Science', 8, 35000.00),
(103, 'Machine Learning', 10, 45000.00);
USE assignment3_q01;

SELECT * FROM courses;
USE assignment3_q02;

INSERT INTO patients
(patient_id, patient_name, age, gender, city)
VALUES
(201, 'Arun Kumar', 35, 'Male', 'Chennai'),
(202, 'Priya Sharma', 29, 'Female', 'Coimbatore'),
(203, 'Karthik Raj', 42, 'Male', 'Madurai');
USE assignment3_q03;

INSERT INTO employees
(employee_id, employee_name, department, salary)
VALUES
(301, 'Meena Krishnan', 'HR', 42000.00),
(302, 'Rahul Kumar', 'IT', 58000.00),
(303, 'Divya Raj', 'Finance', 51000.00);