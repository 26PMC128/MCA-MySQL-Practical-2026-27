/*College Training and Placement Management System

Database & Table Setup */



USE college_db;

CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score INT,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID) ON DELETE RESTRICT,
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
);