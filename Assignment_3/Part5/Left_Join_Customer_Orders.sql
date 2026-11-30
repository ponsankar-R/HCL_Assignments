/*
Task:
Display every customer and their order ID by:

- Combining the customers and orders tables.
- Matching records using customer_id.
- Including customers who have not placed any orders.
- Displaying NULL when a customer has no order.
*/



SELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;