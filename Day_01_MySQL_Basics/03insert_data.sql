USE college_db;

-- Add the two departments.
INSERT INTO department (department_name, building)
VALUES ('Computer Applications', 'Block A'),
       ('Commerce', 'Block B');

-- Check the department IDs.
SELECT * FROM department;

-- Add Arun to Computer Applications, assuming its department ID is 1.
INSERT INTO student
    (student_name, email, age, admission_date, department_id)
VALUES ('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

-- Check that Arun's status defaults to Active.
SELECT * FROM student;