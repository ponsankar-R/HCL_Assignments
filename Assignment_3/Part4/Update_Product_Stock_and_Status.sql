/*
Task:
Update the inventory of products that:

- Belong to the Electronics or Accessories category.
- Have a stock quantity less than 10.

Make the following changes:

- Increase the stock quantity by 20 units.
- Change the product status to In Stock.
*/



UPDATE inventory
SET stock_quantity = stock_quantity + 20,
    status = 'In Stock'
WHERE category IN ('Electronics', 'Accessories')
AND stock_quantity < 10;