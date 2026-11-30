/*
Task:
Increase the price of products that:

- Belong to the Laptop category.

Apply an 8% price increase to every qualifying product.
*/


UPDATE products
SET price = price * 1.08
WHERE category = 'Laptop';