
# CO2 – Activity 05: Transaction Management – COMMIT

**Student Name:** Edwin Biju  
**Register Number:** 26PMC128  
**Course:** MCA MySQL Practical (2026–27)  
**Database:** `college_db`  
**Date:** 14-12-2026  

---

## Objective
Demonstrate transaction control in `college_db` using `START TRANSACTION` and `COMMIT` to permanently save an approved training programme fee increase in an InnoDB table.

---

## Operations Covered (`Day-05-Commit.sql`)
* Started an explicit transaction block using `START TRANSACTION`.
* Displayed the existing `Fee` of a selected training programme (`ProgramID = 201`) using `SELECT`.
* Increased the programme's `Fee` by `500` using `UPDATE ... SET Fee = Fee + 500`.
* Verified the modified fee within the active transaction.
* Executed `COMMIT` to permanently save the change to the database.
* Verified that the updated fee persists after closing the transaction[cite: 5, 11].
