/*
Task:
Display the employee name, department, and salary of employees who:

- Belong to the IT or Finance department.
- Have a salary between 50000 and 80000.
- Satisfy both conditions.
*/



SELECT employee_name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
AND salary BETWEEN 50000 AND 80000;