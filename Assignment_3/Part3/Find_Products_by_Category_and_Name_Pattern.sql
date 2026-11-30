/*
Task:
Display the product name, category, and price of products that:

- Belong to the Laptop or Mobile category.
- Have the word Pro in their product name.
- Satisfy both conditions.
*/


SELECT product_name, category, price
FROM products
WHERE category IN ('Laptop', 'Mobile')
AND product_name LIKE '%Pro%';