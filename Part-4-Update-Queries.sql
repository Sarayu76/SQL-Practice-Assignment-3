-- SQL PRACTICE ASSIGNMENT 3
-- PART 4: UPDATE QUERIES (Q26-Q35)

-- Q26: Correct patient contact number
USE assignment3_q26;

UPDATE patients
SET contact_number = '9876543212'
WHERE patient_id = 1003;

-- Q27: Change Support department to Customer Success
USE assignment3_q27;

UPDATE employees
SET department = 'Customer Success'
WHERE department = 'Support';

-- Q28: Increase Laptop product prices by 8%
USE assignment3_q28;

UPDATE products
SET price = price * 1.08
WHERE category = 'Laptop';

-- Q29: Update delivery charges for orders between 1000 and 5000
USE assignment3_q29;

UPDATE orders
SET delivery_charge = 75.00
WHERE total_amount BETWEEN 1000.00 AND 5000.00;

-- Q30: Upgrade eligible customers to Gold membership
USE assignment3_q30;

UPDATE customers
SET membership = 'Gold',
    discount = 15.00
WHERE total_spent >= 75000.00;

-- Q31: Update book availability
USE assignment3_q31;

UPDATE books
SET available_copies = 5
WHERE category IN ('Programming', 'Database');

-- Q32: Calculate 10% bonus for employees with 3-6 years of experience
USE assignment3_q32;

UPDATE employees
SET bonus = salary * 0.10
WHERE experience_years BETWEEN 3 AND 6;

-- Q33: Delay scheduled flights from Chennai or Coimbatore
USE assignment3_q33;

UPDATE flights
SET status = 'Delayed'
WHERE source_city IN ('Chennai', 'Coimbatore')
AND status = 'Scheduled';

-- Q34: Promote eligible Software Engineers and increase salary by 12%
USE assignment3_q34;

UPDATE employees
SET designation = 'Senior Software Engineer',
    salary = salary * 1.12
WHERE designation = 'Software Engineer'
AND experience_years >= 5;

-- Q35: Restock eligible Electronics and Accessories products
USE assignment3_q35;

UPDATE inventory
SET stock_quantity = stock_quantity + 20,
    status = 'In Stock'
WHERE category IN ('Electronics', 'Accessories')
AND stock_quantity < 10;