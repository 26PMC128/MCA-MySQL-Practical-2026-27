/*Edwin Biju
26PMC128
11/12/2026 CO1*/



/* Part A – CREATE INDEX
 Q1. Create an index named idx_student_name on the student_name column of the student table. 
 Then run SHOW INDEX FROM student; and identify the Key_name, Column_name, and Non_unique columns in the output.*/
use college_db;

 CREATE INDEX idx_student_name
ON student(student_name);

SHOW INDEX FROM student;

/*Q2. Create a unique index named idx_course_code on the course_code column of the course table. What error do you get if you try to create 
it as a non-unique index when duplicate values already exist? (Test by inserting two courses with the same code first, if permitted.)*/

CREATE UNIQUE INDEX idx_course_code
ON course(course_code);

INSERT INTO course (course_code)
VALUES ('CS101'), ('CS101');


/*Q3. Create a composite index named idx_dept_status on (department_id, status) in the student table. 
Explain in one sentence why a composite index might be useful for a query such as:
SELECT * FROM student WHERE department_id = 1 AND status = 'Active';
Note: indexes matter most on large tables; here we only verify syntax and metadata via SHOW INDEX.
*/

CREATE INDEX idx_dept_status
ON student(department_id, status);

SHOW INDEX FROM student;

/* Q4. Write the statement to drop the index idx_student_name from the student table. 
Verify it is gone using SHOW INDEX FROM student;.
*/

DROP INDEX idx_student_name
ON student;

SHOW INDEX FROM student;

/*Q5. Briefly: What is the difference between a PRIMARY KEY and a UNIQUE index in MySQL?
 (Consider NULL values and how many are allowed per table.)


PRIMARY KEY	UNIQUE INDEX
Uniquely identifies each record.	Ensures that values are unique.
Does not allow NULL values.	Allows NULL values (multiple NULLs in MySQL).
Only one PRIMARY KEY per table.	Multiple UNIQUE indexes are allowed per table.
Automatically creates a unique index.	Creates an index to enforce uniqueness.

*/



/*Part B – ALTER TABLE
Q6. Add a new column phone VARCHAR(15) to the student table using ALTER TABLE ... ADD COLUMN. Verify with DESCRIBE student;.
*/

ALTER TABLE student
ADD COLUMN phone VARCHAR(15);

DESCRIBE student;

/*Q7. Modify the phone column so that it becomes VARCHAR(20) and is placed immediately after email.
 Use ALTER TABLE ... MODIFY COLUMN ... AFTER email;. Verify the column order with DESCRIBE student;.*/

 ALTER TABLE student
MODIFY COLUMN phone VARCHAR(20)
AFTER email;

DESCRIBE student;

/*Q8. Rename the column phone to mobile_number using ALTER TABLE ... RENAME COLUMN. Verify with DESCRIBE student;.
Fallback (MySQL 5.7): ALTER TABLE student CHANGE COLUMN phone mobile_number VARCHAR(20);
*/

ALTER TABLE student
RENAME COLUMN phone TO mobile_number;
DESCRIBE student;

/*Q9. Add a CHECK constraint to the student table (after creation) that ensures age <= 60:
ALTER TABLE ... ADD CONSTRAINT chk_age_max CHECK (age <= 60);
Then test it by attempting to insert a student aged 65 and record the error.
*/

ALTER TABLE student
ADD CONSTRAINT chk_age_max
CHECK (age <= 60);

INSERT INTO student
(student_name, age)
VALUES ('Test Student', 65);

/*Q10. Add a DEFAULT value to the building column of the department table:
ALTER TABLE department ALTER COLUMN building SET DEFAULT 'Main Block';
Test it by inserting a department without specifying building.
*/

ALTER TABLE department
ALTER COLUMN building
SET DEFAULT 'Main Block';

INSERT INTO department (department_name)
VALUES ('Computer Science');

SELECT * FROM department;

/*Q11. Drop the mobile_number column from the student table using ALTER TABLE ... DROP COLUMN. Verify with DESCRIBE student;.
*/

ALTER TABLE student
DROP COLUMN mobile_number;

DESCRIBE student;

/*Q12. Rename the table course to course_master using ALTER TABLE ... RENAME TO ....
 Then rename it back to course. Verify with SHOW TABLES;.*/

ALTER TABLE course
RENAME TO course_master;

ALTER TABLE course_master
RENAME TO course;

SHOW TABLES;

/*Part C – TRUNCATE TABLE
Q13. Create a copy of the department table:
CREATE TABLE department_copy AS SELECT * FROM department;
Insert at least three rows into it, then execute TRUNCATE TABLE department_copy; and verify with SELECT COUNT(*) FROM department_copy;.
*/

CREATE TABLE department_copy AS
SELECT * FROM department;

INSERT INTO department_copy
VALUES
(101, 'Computer Science', 'Main Block'),
(102, 'Mathematics', 'Block A'),
(103, 'Commerce', 'Block B');

TRUNCATE TABLE department_copy;

SELECT COUNT(*) FROM department_copy;

/*Q14. Two differences between TRUNCATE TABLE and DELETE FROM
TRUNCATE TABLE	DELETE FROM
Generally faster because it removes all rows without deleting them individually.	Generally slower because rows are deleted individually.
Does not support a WHERE clause.	Supports a WHERE clause to delete specific rows.
Resets AUTO_INCREMENT counter.	Usually does not reset AUTO_INCREMENT counter.
Causes an implicit commit and cannot normally be rolled back.	Can be rolled back when executed inside a transaction using a transactional engine such as InnoDB.*/

/*Q15. What happens if you try to TRUNCATE a table referenced by a FOREIGN KEY from another table? 
Test with the department table (referenced by student) and record the exact error (expected: error 1701, "Cannot truncate a table referenced in a foreign key constraint"). Explain how you would work around it safely.


The department table cannot be truncated because it is referenced by the student table through a FOREIGN KEY constraint.
 MySQL prevents truncation to maintain referential integrity and avoid orphan records.*/


/*Part D – DROP TABLE
Q16. Create a temporary table temp_test (id INT PRIMARY KEY, note VARCHAR(50));. Insert one row, then execute DROP TABLE temp_test;.
 Verify with SHOW TABLES; that it no longer exists.
*/

CREATE TABLE temp_test (
    id INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test (id, note)
VALUES (1, 'Testing DROP TABLE');

SELECT * FROM temp_test;

DROP TABLE temp_test;

SHOW TABLES;

/*Q17. Write the statement to drop department_copy only if it exists (DROP TABLE IF EXISTS).
 Why is IF EXISTS useful in lab scripts that may be re-run?
*/

DROP TABLE IF EXISTS department_copy;

/*Q18. Explain why DROP TABLE department; will fail while the student table still contains rows
 referencing it via the foreign key. What must you do first? (Do not actually drop the department table — describe the steps only.)


The department table is referenced by the student table through a FOREIGN KEY constraint. If student records still reference department records, MySQL prevents dropping the parent table to maintain referential integrity.

What must be done first?
1. Identify the foreign key constraint connecting student and department.
2. Remove the referencing student records or update their foreign key values appropriately.
3. Alternatively, drop the foreign key constraint from the student table if it is no longer required.
4. After removing the foreign key dependency, the department table can be dropped.*/

/*Part E – Integrated Challenge
Q19. Using library_db, write a single script that:
Lists all tables.
Displays the structure of book and member.
Creates an index idx_book_title on book(title).
Adds a column publisher VARCHAR(80) to book.
Renames publisher to publisher_name.
Shows the final structure of book.*/

-- Step 1: Select the database
USE library_db;

-- Step 2: List all tables
SHOW TABLES;

-- Step 3: Display the structure of book
DESCRIBE book;

-- Step 4: Display the structure of member
DESCRIBE member;

-- Step 5: Create an index on book title
CREATE INDEX idx_book_title
ON book(title);

-- Step 6: Add publisher column
ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

-- Step 7: Rename publisher to publisher_name
ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

-- Step 8: Display the final structure
DESCRIBE book;

/*Q20. Write a script that safely resets the book table for a fresh test run without dropping the table structure: 
remove all rows, reset the auto-increment counter to 1, and confirm the row count is zero. 
(Hint: TRUNCATE resets AUTO_INCREMENT automatically — explain why this is preferable to DELETE here.)*/


-- Step 1: Select the database
USE library_db;

-- Step 2: Remove all records and reset AUTO_INCREMENT
TRUNCATE TABLE book;

-- Step 3: Confirm that the table is empty
SELECT COUNT(*) AS total_records
FROM book;

-- Step 4: Verify AUTO_INCREMENT value
SHOW TABLE STATUS LIKE 'book';

/*Q21. Written answer: A colleague says, 
"I always use DROP TABLE and recreate it whenever I need to change a column — it's faster than ALTER TABLE." Give two reasons why 
ALTER TABLE is generally the better choice in a production database, and one situation where dropping and recreating is acceptable.


Two reasons why ALTER TABLE is generally better:

1. Preserves existing data

ALTER TABLE modifies the existing table structure without unnecessarily deleting all stored records. However, some alterations can affect or remove data if they are incompatible.

2. Preserves database relationships

ALTER TABLE generally preserves the table's existing relationships, indexes, 
constraints and other database objects unless the changes specifically affect them. Dropping and recreating a table may remove these objects and break foreign key relationships.

One situation where DROP TABLE and recreating is acceptable:

Dropping and recreating a table is acceptable when working with a temporary
 testing table that contains no important data or relationships and needs a completely fresh structure.

Conclusion: ALTER TABLE is generally the safer choice in production databases because it allows structural changes while preserving important data and database relationships.*/
