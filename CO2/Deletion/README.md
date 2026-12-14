# CO2 – Activity 03: Deleting Records

**Student Name:** Edwin Biju  
**Register Number:** 26PMC128  
**Course:** MCA MySQL Practical (2026–27)  
**Database:** `college_db`  
**Date:** 14-12-2026  

---

## Objective
Remove specific and conditional records from the `Registrations` table in `college_db` using `DELETE FROM` and `WHERE`, verify deletions using `SELECT`, and observe foreign key referential integrity constraints when attempting to delete a referenced parent record.

---

## Operations Covered (`Day-03-Delete.sql`)
* Deleted a specific registration record using its `RegistrationID` (`1 row affected`).
* Deleted all registrations with status `Cancelled` (`1 row affected`).
* Deleted all registrations associated with a specific training programme (`ProgramID = 204`, `2 rows affected`).
* Verified the remaining records in `Registrations` using `SELECT * FROM Registrations`.
* Attempted to delete a parent record (`StudentID = 101`) from `Students` that still had an active child record in `Registrations`[cite: 4, 11].

---

## Observation on Referential Integrity
* **Result:** MySQL rejected the parent deletion with **Error 1451**:
  > `Cannot delete or update a parent row: a foreign key constraint fails (college_db.registrations, CONSTRAINT registrations_ibfk_1 FOREIGN KEY (StudentID) REFERENCES students (StudentID) ON DELETE RESTRICT)`
* **Conclusion:** Because the foreign key relationship enforces `ON DELETE RESTRICT`, MySQL prevents deleting a student while dependent registration records still exist, preserving database referential integrity[cite: 4].
