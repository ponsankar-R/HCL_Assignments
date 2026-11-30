/*
Task:
Calculate the total sales amount for each product by:

- Grouping sales records based on product_name.
- Adding the sales amounts using SUM().

Display the product name and total sales amount with two decimal places.
*/


SELECT product_name,
       CAST(SUM(amount) AS DECIMAL(10,2)) AS total_sales
FROM sales
GROUP BY product_name;
