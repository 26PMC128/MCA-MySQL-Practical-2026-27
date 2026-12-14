-- Activity 3: Deleting records
-- Objective: Remove specific and conditional records from Registrations and observe foreign key constraints.

-- 1. Delete a registration using its RegistrationID
DELETE FROM Registrations
WHERE RegistrationID = 311;

-- 2. Delete all cancelled registrations
DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- 3. Delete registrations belonging to a particular training programme
DELETE FROM Registrations
WHERE ProgramID = 204;

-- 4. Verify that the intended records have been deleted
SELECT * FROM Registrations;

-- 5. Attempt to delete a student who has an associated registration (Referential Integrity Check)
-- Note: If FOREIGN KEY has ON DELETE RESTRICT / NO ACTION, MySQL blocks this with Error 1451.
-- If defined with ON DELETE CASCADE in CO1, MySQL deletes the student and their registrations.
DELETE FROM Students
WHERE StudentID = 101;