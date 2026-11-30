/*
Task:
Display the product ID, product name, category, and price of products that:

- Belong to Electronics, Accessories, or Computer category.
- Have a price between 2000 and 50000.
- Have product names starting with Smart or Pro.
- Satisfy all three conditions.
*/



SELECT product_id, product_name, category, price
FROM products
WHERE category IN ('Electronics', 'Accessories', 'Computer')
AND price BETWEEN 2000 AND 50000
AND (product_name LIKE 'Smart%' OR product_name LIKE 'Pro%');