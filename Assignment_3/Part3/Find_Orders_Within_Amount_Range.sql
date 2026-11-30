/*
Task:
Display the order ID, customer name, and total amount of orders that:

- Were placed in the year 2025.
- Have a total amount between 2000 and 10000.
- Include both boundary values.
*/



SELECT order_id, customer_name, total_amount
FROM orders
WHERE order_year = 2025
AND total_amount BETWEEN 2000 AND 10000;