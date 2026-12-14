```markdown
# CO2: DML Commands & Basic SELECT Statements

**Student Name:** Edwin Biju  
**Register Number:** 26PMC128  
**Course:** MCA MySQL Practical (2026–27)  
**Date:** 14-12-2026  

---

## Scenario: College Training and Placement Management System

This module implements a continuous real-world database scenario for a **College Training and Placement Management System**[cite: 2]. The database manages student profiles, placement training programmes, student course registrations, and scholarship eligibility records[cite: 2, 3, 4].

---

## Database Schema

The database (`CollegePlacementDB`) consists of four relational tables:

| Table Name | Key Attributes | Description |
| :--- | :--- | :--- |
| **`Students`** | `StudentID` (PK), `StudentName`, `Gender`, `Department`, `Semester`, `CGPA`, `City` | Stores academic and demographic details of students. |
| **`TrainingPrograms`** | `ProgramID` (PK), `ProgramName`, `Trainer`, `Fee`, `Duration` | Stores details of placement training courses offered by the college. |
| **`Registrations`** | `RegistrationID` (PK), `StudentID` (FK), `ProgramID` (FK), `RegistrationDate`, `Status`, `Score` | Tracks student enrollments, completion statuses, and assessment scores. |
| **`ScholarshipStudents`** | `StudentID` (PK), `StudentName`, `Department`, `CGPA` | Maintains a separate list of students eligible for scholarship consideration ($\text{CGPA} \ge 8.0$).[cite: 2, 3, 4] |

---

## Completed Files & Activities

### 1. Database & Table Creation (`Database & Table Setup.sql`)
* **Objective:** Create the `CollegePlacementDB` database and define the four core tables (`Students`, `TrainingPrograms`, `Registrations`, and `ScholarshipStudents`) with primary keys, data types, and foreign key referential integrity constraints (`ON DELETE RESTRICT` and `ON DELETE CASCADE`)[cite: 3, 4, 16].

### 2. Activity 01: Inserting Records into Tables (`inserting_records_intotables.sql`)
* **Objective:** Populate the database with initial sample data using `INSERT INTO ... VALUES` and verify the records with `SELECT` queries:
  * Inserted **10 student records** across multiple departments (`MCA`, `MBA`, `BCA`, `BBA`), semesters, cities (including `NULL` values for missing city records), and CGPAs.
  * Inserted **4 training programmes** with varying trainers, durations, and fees.
  * Inserted **12 student registrations** covering `Registered`, `Completed`, and `Cancelled` statuses along with `NULL` scores for pending assessments[cite: 3, 8, 16].

```
