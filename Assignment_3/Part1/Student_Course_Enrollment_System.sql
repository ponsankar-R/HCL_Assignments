-- Task: Create the students, courses, and enrollments tables with:
-- - Student ID, course ID, and enrollment ID as PRIMARY KEYS.
-- - Student name as NOT NULL.
-- - Student email as NOT NULL and UNIQUE.
-- - Student age must be at least 17.
-- - Course name as NOT NULL and UNIQUE.
-- - Course duration must be greater than zero.
-- - Enrollment student ID and course ID as FOREIGN KEYS.
-- - Student and course combination must be UNIQUE.
-- - Enrollment status defaults to Active.

CREATE TABLE students (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    age INT CHECK (age >= 17)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL UNIQUE,
    duration_months INT CHECK (duration_months > 0)
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_status VARCHAR(20) DEFAULT 'Active',
    FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    FOREIGN KEY (course_id)
        REFERENCES courses(course_id),
    UNIQUE (student_id, course_id)
);