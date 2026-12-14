-- Activity 4: Inserting records using a subquery
-- Objective: Populate ScholarshipStudents with students having CGPA >= 8.0 and sync newly eligible students.

-- 1. Insert all eligible students (CGPA >= 8.0) from Students into ScholarshipStudents
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;

-- 2. Display all records in ScholarshipStudents
SELECT * FROM ScholarshipStudents;

-- 3. Update the CGPA of one student in Students so that they become eligible (>= 8.0)
UPDATE Students
SET CGPA = 8.25
WHERE StudentID = 108;

-- 4. Execute another INSERT using a subquery to add only newly eligible students (avoiding duplicates)
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
  AND StudentID NOT IN (SELECT StudentID FROM ScholarshipStudents);

-- 5. Verify that ScholarshipStudents contains all expected records
SELECT * FROM ScholarshipStudents;