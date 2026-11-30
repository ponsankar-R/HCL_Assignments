/*
Task:
Display the employee name and department name by:

- Combining the employees and departments tables.
- Matching records using department_id.
- Displaying only employees who have a matching department.
*/


SELECT e.employee_name, d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;