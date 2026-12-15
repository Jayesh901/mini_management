-- Task 6: SQL & Data Handling
-- 1. Create an employee table
CREATE TABLE IF NOT EXISTS employees (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    phone TEXT NOT NULL,
    department TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Insert an employee record
INSERT INTO employees (first_name, last_name, email, phone, department)
VALUES ('John', 'Doe', 'john.doe@example.com', '+1-555-0199', 'Engineering');

-- 3. Fetch all employees
SELECT * FROM employees;

-- 4. Update employee details
UPDATE employees
SET phone = '+1-555-9999', department = 'Product'
WHERE email = 'john.doe@example.com';

-- 5. Delete an employee record
DELETE FROM employees
WHERE email = 'john.doe@example.com';
