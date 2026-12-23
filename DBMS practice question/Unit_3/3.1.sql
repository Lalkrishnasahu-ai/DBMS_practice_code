-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 3
-- Question Number: 3.1
-- Practical Title: Academic Records: DDL, DML & Constraints

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(80) UNIQUE NOT NULL
);
CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    faculty_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL,
    age INT CHECK (age >= 16),
    dept_id INT NOT NULL REFERENCES Department(dept_id)
);
CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits BETWEEN 1 AND 6),
    dept_id INT NOT NULL REFERENCES Department(dept_id),
    faculty_id INT REFERENCES Faculty(faculty_id)
);
CREATE TABLE Enrollment (
    student_id INT REFERENCES Student(student_id),
    course_id INT REFERENCES Course(course_id),
    semester VARCHAR(20) NOT NULL,
    grade VARCHAR(2),
    PRIMARY KEY (student_id, course_id, semester)
);

INSERT INTO Department VALUES
(1, 'CSE'), (2, 'ECE'), (3, 'Mechanical');
INSERT INTO Faculty VALUES
(1, 'Dr. Rao', 1), (2, 'Dr. Sen', 1),
(3, 'Dr. Iyer', 2), (4, 'Dr. Das', 3);
INSERT INTO Student VALUES
(101, 'Aarav', 'aarav@uni.edu', 19, 1),
(102, 'Diya', 'diya@uni.edu', 18, 1),
(103, 'Kabir', 'kabir@uni.edu', 20, 2),
(104, 'Meera', 'meera@uni.edu', 19, 2),
(105, 'Rohan', 'rohan@uni.edu', 21, 3),
(106, 'Anaya', 'anaya@uni.edu', 18, 3),
(107, 'Ishaan', 'ishaan@uni.edu', 20, 1),
(108, 'Sara', 'sara@uni.edu', 19, 2);
INSERT INTO Course VALUES
(201, 'DBMS', 4, 1, 1), (202, 'DSA', 4, 1, 2),
(203, 'Networks', 3, 1, 1), (204, 'Digital Logic', 3, 2, 3),
(205, 'Circuits', 4, 2, 3), (206, 'Thermodynamics', 3, 3, 4);
INSERT INTO Enrollment VALUES
(101,201,'Sem 1','A'), (102,201,'Sem 1','B'),
(103,204,'Sem 1','A'), (104,205,'Sem 1','B'),
(105,206,'Sem 1','A'), (106,206,'Sem 1','B'),
(107,202,'Sem 1','A'), (108,204,'Sem 1','A'),
(101,202,'Sem 1','B'), (102,203,'Sem 1','A'),
(103,205,'Sem 1','B'), (104,204,'Sem 1','A');

ALTER TABLE Student ADD COLUMN city VARCHAR(60);
UPDATE Student SET city = 'Bhilai' WHERE student_id IN (101,102,107);
UPDATE Student SET city = 'Durg' WHERE city IS NULL;

-- Safe deletion: remove one enrollment record, not a referenced parent row.
DELETE FROM Enrollment
WHERE student_id = 108 AND course_id = 204 AND semester = 'Sem 1';

SELECT d.dept_name, COUNT(s.student_id) AS student_count
FROM Department d LEFT JOIN Student s USING (dept_id)
GROUP BY d.dept_name ORDER BY d.dept_name;

-- Invalid data examples (uncomment and run separately to see constraint errors):
-- INSERT INTO Student VALUES (101, 'Duplicate', 'dup@uni.edu', 18, 1, 'Bhilai');
-- INSERT INTO Student VALUES (109, 'Underage', 'young@uni.edu', 12, 1, 'Bhilai');
-- DROP TABLE Department; -- blocked while dependent foreign keys exist unless CASCADE is used.