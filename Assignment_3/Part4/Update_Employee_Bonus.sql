/*
Task:
Calculate and update the bonus of employees who:

- Have between 3 and 6 years of experience.
- Include both boundary values.

Set their bonus to 10% of their current salary.
*/


UPDATE employees
SET bonus = salary * 0.10
WHERE experience_years BETWEEN 3 AND 6;