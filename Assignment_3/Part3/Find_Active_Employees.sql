/*
Task:
Display the employee ID, employee name, and department of employees who:

- Have an Active status.
*/


SELECT employee_id, employee_name, department
FROM employees
WHERE status = 'Active';