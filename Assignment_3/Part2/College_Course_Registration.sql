/*
Task:
Insert the following three courses into the courses table:

- Course 101: Python Programming, 6 months, fee 25000.00.
- Course 102: Data Science, 8 months, fee 35000.00.
- Course 103: Machine Learning, 10 months, fee 45000.00.
*/

INSERT INTO courses (course_id, course_name, duration_months, course_fee)
VALUES
(101, 'Python Programming', 6, 25000.00),
(102, 'Data Science', 8, 35000.00),
(103, 'Machine Learning', 10, 45000.00);