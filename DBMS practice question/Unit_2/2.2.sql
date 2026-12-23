-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 2
-- Question Number: 2.2
-- Practical Title: Relational Algebra Query Workbench

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(80) NOT NULL
);
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    dept_id INT REFERENCES Department(dept_id)
);
CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    title VARCHAR(80) NOT NULL,
    dept_id INT REFERENCES Department(dept_id)
);
CREATE TABLE Enrollment (
    student_id INT REFERENCES Student(student_id),
    course_id INT REFERENCES Course(course_id),
    grade VARCHAR(2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO Department VALUES (1, 'CSE'), (2, 'ECE');
INSERT INTO Student VALUES (1, 'Asha', 1), (2, 'Rohan', 1), (3, 'Mira', 2);
INSERT INTO Course VALUES (10, 'DBMS', 1), (11, 'DSA', 1), (12, 'Circuits', 2);
INSERT INTO Enrollment VALUES (1, 10, 'A'), (1, 11, 'B'), (2, 10, 'A'), (3, 12, 'B');

-- 1. Students of a department (CSE):
-- Relational algebra: sigma dept_name='CSE' (Department join Student)
SELECT s.* FROM Student s JOIN Department d USING (dept_id)
WHERE d.dept_name = 'CSE';

-- 2. Students enrolled in DBMS:
-- Relational algebra: Student join Enrollment join Course, then select DBMS.
SELECT DISTINCT s.* FROM Student s
JOIN Enrollment e USING (student_id)
JOIN Course c USING (course_id)
WHERE c.title = 'DBMS';

-- 3. Courses with no enrolments:
-- Relational algebra: Course minus (Course join Enrollment, projected to Course).
SELECT c.* FROM Course c
WHERE NOT EXISTS (SELECT 1 FROM Enrollment e WHERE e.course_id = c.course_id);

-- 4. Students enrolled in every course offered by CSE (division concept):
SELECT s.* FROM Student s
WHERE NOT EXISTS (
    SELECT 1 FROM Course c
    JOIN Department d ON d.dept_id = c.dept_id
    WHERE d.dept_name = 'CSE'
      AND NOT EXISTS (
          SELECT 1 FROM Enrollment e
          WHERE e.student_id = s.student_id AND e.course_id = c.course_id
      )
);

-- 5. Students enrolled in either DBMS or DSA (union):
SELECT s.* FROM Student s
JOIN Enrollment e USING (student_id)
JOIN Course c USING (course_id)
WHERE c.title = 'DBMS'
UNION
SELECT s.* FROM Student s
JOIN Enrollment e USING (student_id)
JOIN Course c USING (course_id)
WHERE c.title = 'DSA';

-- Intermediate results for three expressions:
-- Student join Department:
-- (1,Asha,1,CSE), (2,Rohan,1,CSE), (3,Mira,2,ECE)
-- DBMS enrolment join:
-- (Asha, DBMS), (Rohan, DBMS)
-- Course left join Enrollment:
-- (DBMS, 2 enrolments), (DSA, 1 enrolment), (Circuits, 1 enrolment)