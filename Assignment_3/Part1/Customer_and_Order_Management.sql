-- Task: Create the customers and orders tables with:
-- - Customer ID and order ID as PRIMARY KEYS.
-- - Customer name as NOT NULL.
-- - Email as NOT NULL and UNIQUE.
-- - Orders must reference an existing customer.
-- - Order amount cannot be negative.
-- - Order status defaults to Pending.

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_amount DECIMAL(10,2)
        CHECK (order_amount >= 0),
    order_status VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);