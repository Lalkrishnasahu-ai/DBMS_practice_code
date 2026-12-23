-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 4
-- Question Number: 4.1
-- Practical Title: Functional Dependency & Candidate-Key Analyzer

-- Relation:
-- UNIVERSITY_RECORD(Student_ID, Student_Name, Dept_ID, Dept_Name,
-- Course_ID, Course_Name, Faculty_ID, Faculty_Name, Grade)
--
-- Assumed functional dependencies:
-- Student_ID -> Student_Name, Dept_ID
-- Dept_ID -> Dept_Name
-- Course_ID -> Course_Name, Faculty_ID
-- Faculty_ID -> Faculty_Name
-- (Student_ID, Course_ID) -> Grade
--
-- Candidate key: (Student_ID, Course_ID)
-- Closure calculation:
-- Start: {Student_ID, Course_ID}
-- Student_ID adds Student_Name and Dept_ID; Dept_ID adds Dept_Name.
-- Course_ID adds Course_Name and Faculty_ID; Faculty_ID adds Faculty_Name.
-- Pair adds Grade. Therefore closure contains every attribute.
--
-- Student_ID alone does not determine Course_ID or Grade.
-- Course_ID alone does not determine Student_ID or Grade.
-- Thus neither is a candidate key; the pair is minimal.
-- Super keys: the candidate key plus any additional attributes.
-- Primary key selected: (Student_ID, Course_ID).
--
-- Partial dependencies (on part of composite key):
-- Student_ID -> Student_Name, Dept_ID
-- Course_ID -> Course_Name, Faculty_ID
-- Transitive dependencies:
-- Student_ID -> Dept_ID -> Dept_Name
-- Course_ID -> Faculty_ID -> Faculty_Name

CREATE TABLE University_Record (
    student_id INT NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    dept_id INT NOT NULL,
    dept_name VARCHAR(80) NOT NULL,
    course_id INT NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    faculty_id INT NOT NULL,
    faculty_name VARCHAR(100) NOT NULL,
    grade VARCHAR(2),
    PRIMARY KEY (student_id, course_id)
);

INSERT INTO University_Record VALUES
(1,'Aman',10,'CSE',100,'DBMS',501,'Dr Rao','A'),
(1,'Aman',10,'CSE',101,'DSA',502,'Dr Sen','B'),
(2,'Neha',10,'CSE',100,'DBMS',501,'Dr Rao','A');

SELECT * FROM University_Record;

-- Attribute closure can be checked conceptually using the steps above.
-- This table intentionally shows the original denormalized relation for analysis.