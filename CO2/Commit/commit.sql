-- Activity 5: Transaction management - COMMIT
-- Objective: Permanently save an approved programme fee increase using COMMIT.

-- Start an explicit transaction
START TRANSACTION;

-- 1. Display the existing fee of a selected training programme
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;

-- 2. Increase the programme fee by 500
UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 201;

-- 3. Verify the updated fee inside the transaction
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;

-- 4. Execute COMMIT to permanently save the change
COMMIT;

-- 5. Verify that the updated fee remains available after closing the transaction
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;