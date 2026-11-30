/*
Task:
Display every department along with its employees by:

- Combining the employees and departments tables.
- Matching records using department_id.
- Including departments even when they have no employees.
- Displaying NULL when a department has no employee.
*/


SELECT e.employee_name, d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;