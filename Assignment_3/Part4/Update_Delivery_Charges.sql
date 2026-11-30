/*
Task:
Update the delivery charge of orders that:

- Have a total amount between 1000 and 5000.
- Include both boundary values.

Set the delivery charge to 75.00.
*/



UPDATE orders
SET delivery_charge = 75.00
WHERE total_amount BETWEEN 1000 AND 5000;