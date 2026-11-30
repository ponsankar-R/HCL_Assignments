/*
Task:
Update employees who:

- Currently hold the designation Software Engineer.
- Have at least 5 years of experience.

Make the following changes:

- Change their designation to Senior Software Engineer.
- Increase their salary by 12%.
*/


UPDATE employees
SET designation = 'Senior Software Engineer',
    salary = salary * 1.12
WHERE designation = 'Software Engineer'
AND experience_years >= 5;