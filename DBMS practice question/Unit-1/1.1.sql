-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 1
-- Question Number: 1.1
-- Practical Title: University Database Blueprint
-- PostgreSQL implementation of the proposed university logical schema.

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(80) NOT NULL UNIQUE
);

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    dept_id INT REFERENCES Department(dept_id)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_title VARCHAR(100) NOT NULL,
    credits INT CHECK (credits BETWEEN 1 AND 6),
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);

CREATE TABLE Enrollment (
    student_id INT REFERENCES Student(student_id),
    course_id INT REFERENCES Course(course_id),
    semester VARCHAR(20) NOT NULL,
    grade VARCHAR(2),
    PRIMARY KEY (student_id, course_id, semester)
);

INSERT INTO Department VALUES
(1, 'Computer Science'), (2, 'Mechanical'), (3, 'Electrical');

INSERT INTO Student VALUES
(101, 'Aarav', 'aarav@example.com', 1),
(102, 'Diya', 'diya@example.com', 2);

INSERT INTO Course VALUES
(201, 'Database Systems', 4, 1),
(202, 'Thermodynamics', 3, 2);

INSERT INTO Enrollment VALUES
(101, 201, 'Semester 1', 'A'),
(102, 202, 'Semester 1', 'B');

SELECT * FROM Department;
SELECT * FROM Student;
SELECT * FROM Course;
SELECT * FROM Enrollment;

-- Database users and responsibilities:
-- Administrator: security, backup, recovery and user management.
-- Faculty: view enrolled students and enter academic information.
-- Student: view own profile, courses and grades.
-- Examination cell: manage examinations and publish results.

-- Three-schema architecture:
-- External: user-specific views, e.g. a student sees own grades.
-- Conceptual: complete logical schema shown by the four tables above.
-- Internal: physical files, indexes and storage pages managed by PostgreSQL.
-- Logical data independence: adding a column to Course need not change student views.
-- Physical data independence: adding an index changes storage/access paths, not table users.