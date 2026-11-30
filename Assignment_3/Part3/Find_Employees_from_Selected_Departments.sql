/*
Task:
Display the employee name, department, and salary of employees who:

- Belong to the IT or Finance department.
*/


SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance');