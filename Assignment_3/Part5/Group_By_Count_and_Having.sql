/*
Task:
Identify departments that:

- Have more than two employees.
- Are grouped based on their department.

Display the department and employee count.
Use COUNT() and HAVING to filter the grouped results.
*/



SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) > 2;