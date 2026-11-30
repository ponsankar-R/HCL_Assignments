/*
Task:
Generate a customer order summary by displaying:

- Every customer's name.
- The number of orders placed by each customer.
- The total amount spent by each customer.

Conditions:

- Include customers who have not placed any orders.
- Display 0 for the order count and total spending when no orders exist.
- Display the total spending with two decimal places.
*/



SELECT c.customer_name,
       COUNT(o.order_id) AS order_count,
       CAST(COALESCE(SUM(o.amount), 0) AS DECIMAL(10,2)) AS total_spending
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;