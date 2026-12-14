# CO2 – Activity 04: Inserting Records Using a Subquery

**Student Name:** Edwin Biju  
**Register Number:** 26PMC128  
**Course:** MCA MySQL Practical (2026–27)  
**Database:** `college_db`  
**Date:** 14-12-2026  

---

## Objective
Populate the `ScholarshipStudents` table in `college_db` with eligible students ($\text{CGPA} \ge 8.0$) retrieved from the `Students` table using `INSERT INTO ... SELECT` subqueries, update an existing student's CGPA to meet the threshold, and insert newly eligible students without duplicating existing records.

---

## Operations Covered (`Day-04-Insert-Subquery.sql`)
* Inserted initial eligible students ($\text{CGPA} \ge 8.0$) from `Students` into `ScholarshipStudents` using a `SELECT` subquery.
* Verified the inserted scholarship records using `SELECT * FROM ScholarshipStudents`.
* Updated the `CGPA` of a student (`StudentID = 108`) in `Students` to `8.25` so they satisfy the scholarship criterion.
* Executed a second `INSERT INTO ... SELECT` subquery with a `NOT IN` filter to append only newly eligible students and avoid primary key duplication.
* Confirmed that `ScholarshipStudents` contains all expected eligible student records[cite: 4, 11].
