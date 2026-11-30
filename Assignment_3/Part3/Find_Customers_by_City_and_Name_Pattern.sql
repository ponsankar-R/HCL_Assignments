/*
Task:
Display the customer ID, customer name, and city of customers who:

- Are from Chennai or Coimbatore.
- Have names ending with the letter a.
- Satisfy both conditions.
*/


SELECT customer_id, customer_name, city
FROM customers
WHERE city IN ('Chennai', 'Coimbatore')
AND customer_name LIKE '%a';