/*
Task:
Display the customer ID and customer name of customers whose:

- Names start with the letter A.
*/


SELECT customer_id, customer_name
FROM customers
WHERE customer_name LIKE 'A%';