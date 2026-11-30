/*
Task:
Display the employee name, department, experience, and salary of employees who:

- Belong to IT, Data Science, or Engineering.
- Have between 3 and 8 years of experience.
- Have the letter a in their name.
*/


SELECT employee_name, department, experience_years, salary
FROM employees
WHERE department IN ('IT', 'Data Science', 'Engineering')
AND experience_years BETWEEN 3 AND 8
AND employee_name LIKE '%a%';