-- Task: Create the departments and employees tables with:
-- - Department ID and employee ID as PRIMARY KEYS.
-- - Department name as NOT NULL and UNIQUE.
-- - Location as optional.
-- - Employee name as NOT NULL.
-- - Email as NOT NULL and UNIQUE.
-- - Department ID in employees as FOREIGN KEY.
-- - Salary cannot be negative.
-- - Employment status defaults to Active.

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
    employment_status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);