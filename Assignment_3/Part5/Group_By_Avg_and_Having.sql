/*
Task:
Identify departments whose:

- Average employee salary is greater than 60000.
- Employees are grouped based on their department.

Display the department and average salary with two decimal places.
Use AVG() and HAVING to filter the grouped results.
*/



SELECT department,
       CAST(AVG(salary) AS DECIMAL(10,2)) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;