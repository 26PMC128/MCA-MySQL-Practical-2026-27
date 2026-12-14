-- Activity 1: Inserting records into tables
-- Objective: Populate Students (10+ records), TrainingPrograms (4+ records), and Registrations (12+ records)
-- with varied departments, cities, CGPAs, fees, statuses, and NULL values for later exercises.

-- 1. Insert 10 students into the Students table
INSERT INTO Students (StudentID, StudentName, Gender, Department, Semester, CGPA, City) VALUES
(101, 'Aarav Menon', 'Male', 'MCA', 2, 8.60, 'Kottayam'),
(102, 'Ananya Nair', 'Female', 'MCA', 4, 8.95, 'Ernakulam'),
(103, 'Rohan Varghese', 'Male', 'MBA', 2, 7.40, 'Idukki'),
(104, 'Meera Krishnan', 'Female', 'BCA', 4, 6.80, 'Kottayam'),
(105, 'Kiran Das', 'Male', 'MCA', 2, 5.90, 'Thrissur'),
(106, 'Diya Thomas', 'Female', 'MBA', 4, 8.50, 'Ernakulam'),
(107, 'Sandeep Pillai', 'Male', 'BCA', 6, 7.00, NULL),
(108, 'Nandana Kurup', 'Female', 'MCA', 3, 7.85, 'Idukki'),
(109, 'Rahul', 'Male', 'BBA', 2, 6.40, 'Alappuzha'),
(110, 'Sana Fathima', 'Female', 'MBA', 3, 9.10, NULL);

-- 2. Insert 4 training programmes into the TrainingPrograms table
INSERT INTO TrainingPrograms (ProgramID, ProgramName, Trainer, Fee, Duration) VALUES
(201, 'Core Java & Spring Boot', 'Arun Kumar', 6000.00, '6 Weeks'),
(202, 'Full Stack Web Development', 'Sneha Mathew', 8500.00, '8 Weeks'),
(203, 'Data Analytics with Python', 'Arun Kumar', 4500.00, '4 Weeks'),
(204, 'Aptitude & Soft Skills', 'Priya George', 2500.00, '3 Weeks')
(205, 'Python & Django', 'Samuel Samson', 5500.00, '6 Weeks');

-- 3. Insert 12 registrations with Registered, Completed, and Cancelled statuses
INSERT INTO Registrations (RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score) VALUES
(301, 101, 201, '2026-11-01', 'Completed', 88),
(302, 102, 201, '2026-11-01', 'Completed', 92),
(303, 103, 204, '2026-11-02', 'Completed', 74),
(304, 104, 203, '2026-11-03', 'Registered', NULL),
(305, 105, 204, '2026-11-04', 'Cancelled', NULL),
(306, 106, 202, '2026-11-05', 'Completed', 81),
(307, 107, 203, '2026-11-05', 'Registered', 65),
(308, 108, 201, '2026-11-06', 'Registered', NULL),
(309, 109, 204, '2026-11-07', 'Completed', 48),
(310, 110, 202, '2026-11-08', 'Completed', 95),
(311, 101, 203, '2026-11-09', 'Cancelled', NULL),
(312, 102, 202, '2026-11-10', 'Registered', 84);

-- Verification queries
SELECT * FROM Students;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;