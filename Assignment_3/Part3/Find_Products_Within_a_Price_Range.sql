/*
Task:
Display the product name and price of products that:

- Have a price between 1000 and 5000.
- Include both boundary values.
*/



SELECT product_name, price
FROM products
WHERE price BETWEEN 1000 AND 5000;