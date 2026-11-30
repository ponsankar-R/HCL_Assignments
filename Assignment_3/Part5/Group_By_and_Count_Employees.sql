/*
Task:
Find the number of employees working in each department by:

- Grouping employees based on their department.
- Counting the employees in each department.

Display the department and the employee count.
*/


SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;