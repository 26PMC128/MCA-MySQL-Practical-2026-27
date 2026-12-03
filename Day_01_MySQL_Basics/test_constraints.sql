-- Course: MySQL Practical
-- Session: Day 01 - MySQL Basics
-- Topic: Test Your Constraints
-- Purpose: Check that the student table rules work
-- Author: Edwin Biju
-- Date: 03-12-2026

USE college_db;

-- Experiment 1 - Duplicate primary key
INSERT INTO student
(student_id, student_name, email, age, admission_date, department_id)
VALUES
(1, 'ID Test', 'id@test.example', 21, '2026-06-01', 1);

-- Experiment 2 - NULL in a NOT NULL column
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
(NULL, 'name@test.example', 21, '2026-06-01', 1);

-- Experiment 3 - Duplicate email
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Email Test', 'arun@gmail.com', 21, '2026-06-01', 1);

-- Experiment 4 - CHECK constraint violation
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Age Test', 'age@test.example', 15, '2026-06-01', 1);

-- Experiment 5 - FOREIGN KEY violation
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Department Test', 'dept@test.example', 21, '2026-06-01', 99);

-- Experiment 6 - DEFAULT constraint
INSERT INTO student
(student_name, email, age, admission_date, department_id)
VALUES
('Meera Joseph', 'meera@test.example', 20, '2026-06-01', 1);

-- Check the default status assigned to Meera.
SELECT student_name, status
FROM student
WHERE email = 'meera@test.example';