/*
Task:
Implement a FULL JOIN equivalent in MySQL to display:

- All customers and their corresponding orders.
- Customers who have not placed any orders.
- Orders that do not have a matching customer.

Display the customer ID, customer name, order ID, and order amount.
Display NULL for the missing side of unmatched records.
*/




SELECT c.customer_id,
       c.customer_name,
       o.order_id,
       o.amount
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id

UNION ALL


SELECT c.customer_id,
       c.customer_name,
       o.order_id,
       o.amount
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;