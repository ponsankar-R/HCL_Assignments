-- Task: Create the bank_accounts table with:
-- - account_id as PRIMARY KEY.
-- - customer_name as NOT NULL.
-- - account_number as NOT NULL and UNIQUE.
-- - balance as an optional field.
-- - status with default value Active.

CREATE TABLE bank_accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,
    balance DECIMAL(12,2),
    status VARCHAR(20) DEFAULT 'Active'
);