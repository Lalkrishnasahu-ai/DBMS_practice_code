-- Name: Lal krishna Sahu
-- Roll Number: RU-25-10743
-- Unit Number: 2
-- Question Number: 2.1
-- Practical Title: Relational Model, Keys & Integrity Constraints

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    roll_no VARCHAR(20) UNIQUE NOT NULL,
    student_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE NOT NULL
);

CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Exam (
    exam_id INT PRIMARY KEY,
    subject_id INT NOT NULL REFERENCES Subject(subject_id),
    exam_date DATE NOT NULL
);

CREATE TABLE Question (
    question_id INT PRIMARY KEY,
    exam_id INT NOT NULL REFERENCES Exam(exam_id),
    question_text TEXT NOT NULL,
    max_marks INT NOT NULL CHECK (max_marks > 0)
);

CREATE TABLE Student_Response (
    student_id INT REFERENCES Student(student_id),
    question_id INT REFERENCES Question(question_id),
    answer_text TEXT,
    marks_awarded INT CHECK (marks_awarded >= 0),
    PRIMARY KEY (student_id, question_id)
);

INSERT INTO Student VALUES
(1, 'RU001', 'Aman', 'aman@example.com'),
(2, 'RU002', 'Neha', 'neha@example.com');
INSERT INTO Subject VALUES (10, 'DBMS'), (11, 'Mathematics');
INSERT INTO Exam VALUES (100, 10, '2026-12-20');
INSERT INTO Question VALUES (1000, 100, 'Define DBMS.', 5);
INSERT INTO Student_Response VALUES (1, 1000, 'Database management system', 4);

SELECT s.student_name, sub.subject_name, q.question_text,
       r.answer_text, r.marks_awarded
FROM Student_Response r
JOIN Student s ON s.student_id = r.student_id
JOIN Question q ON q.question_id = r.question_id
JOIN Exam e ON e.exam_id = q.exam_id
JOIN Subject sub ON sub.subject_id = e.subject_id;

-- Candidate keys: Student.student_id, roll_no and email are candidate keys.
-- Primary key selected: student_id. Super keys are any sets containing a candidate key.
-- Foreign keys connect Exam to Subject, Question to Exam, and Student_Response to
-- Student and Question.
-- Domain integrity: CHECK constraints restrict max_marks and marks_awarded.
-- Entity integrity: primary keys cannot be NULL or duplicated.
-- Referential integrity: foreign keys must refer to existing parent rows.

-- Invalid examples (run separately; PostgreSQL rejects them):
-- INSERT INTO Student VALUES (1, 'RU003', 'Test', 'test@example.com');
-- Rejected: duplicate primary key student_id.
-- INSERT INTO Student_Response VALUES (99, 9999, 'Answer', 3);
-- Rejected: student_id and question_id do not exist in parent tables.
-- UPDATE Question SET max_marks = -2 WHERE question_id = 1000;
-- Rejected: CHECK (max_marks > 0).