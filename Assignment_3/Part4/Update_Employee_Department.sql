/*
Task:
Update the department of employees who:

- Currently belong to the Support department.

Change their department to Customer Success.
*/



UPDATE employees
SET department = 'Customer Success'
WHERE department = 'Support';