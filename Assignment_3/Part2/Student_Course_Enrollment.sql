/*
Task:
Write SQL statements to:

- Insert three students into the students table.
- Insert two courses into the courses table.
- Insert the specified enrollment records into the enrollments table.

Student Records:
- 501: Arun Prakash, arun@example.com, age 20.
- 502: Kavya Devi, kavya@example.com, age 19.
- 503: Rohit Kumar, rohit@example.com, age 21.

Course Records:
- 601: Python Programming, duration 6 months.
- 602: Data Science, duration 8 months.

Enrollment Records:
- Enrollment 701: Student 501 enrolled in Course 601.
- Enrollment 702: Student 502 enrolled in Course 601.
- Enrollment 703: Student 503 enrolled in Course 602.

Do not explicitly specify enrollment_status.
Its default value should automatically be set to Active.
*/



INSERT INTO students (student_id, student_name, email, age)
VALUES
(501, 'Arun Prakash', 'arun@example.com', 20),
(502, 'Kavya Devi', 'kavya@example.com', 19),
(503, 'Rohit Kumar', 'rohit@example.com', 21);


INSERT INTO courses (course_id, course_name, duration_months)
VALUES
(601, 'Python Programming', 6),
(602, 'Data Science', 8);

INSERT INTO enrollments (enrollment_id, student_id, course_id)
VALUES
(701, 501, 601),
(702, 502, 601),
(703, 503, 602);