-- ==================================================
-- COLLEGE TRAINING AND PLACEMENT MANAGEMENT SYSTEM
-- DML COMMANDS AND BASIC SELECT STATEMENTS
-- Student: LIBIN C
-- Register Number: 26PMC136
-- Programme: MCA
-- ==================================================


-- ==================================================
-- PROJECT: COLLEGE TRAINING AND PLACEMENT MANAGEMENT
-- DATABASE: college_db
-- ACTIVITY: 02 - UPDATING EXISTING RECORDS
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To update student details, training programme
-- information and student registration records.
-- ==================================================


-- ==================================================
-- 1. CHANGE THE CITY OF A STUDENT
-- ==================================================

-- Update the city of student with StudentID 101.

UPDATE Students
SET City = 'Kochi'
WHERE StudentID = 101;

-- Verify the updated city.

SELECT * FROM Students
WHERE StudentID = 101;


-- ==================================================
-- 2. UPDATE THE CGPA OF A STUDENT
-- ==================================================

-- Update the CGPA of student with StudentID 103.

UPDATE Students
SET CGPA = 8.00
WHERE StudentID = 103;

-- Verify the updated CGPA.

SELECT StudentID, StudentName, CGPA
FROM Students
WHERE StudentID = 103;


-- ==================================================
-- 3. INCREASE TRAINING PROGRAMME FEE BY 10%
-- ==================================================

-- Increase the fee of programme 201 by 10%.

UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 201;

-- Verify the updated programme fee.

SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 201;


-- ==================================================
-- 4. CHANGE REGISTRATION STATUS
-- ==================================================

-- Change the registration status from Registered
-- to Completed for RegistrationID 301.

UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 301
AND Status = 'Registered';

-- Verify the updated registration status.

SELECT * FROM Registrations
WHERE RegistrationID = 301;


-- ==================================================
-- 5. UPDATE SCORES FOR A PARTICULAR PROGRAMME
-- ==================================================

-- Set the scores of all registrations belonging
-- to programme 201 to 80.

UPDATE Registrations
SET Score = 80
WHERE ProgramID = 201;

-- Verify the updated scores.

SELECT RegistrationID, StudentID, ProgramID, Score
FROM Registrations
WHERE ProgramID = 201;


-- ==================================================
-- 6. UPDATE STATUS OF ALL REGISTRATIONS
--    BELONGING TO A PARTICULAR PROGRAMME
-- ==================================================

-- Change the status of all registrations
-- belonging to programme 203 to Completed.

UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 203;

-- Verify the updated registration statuses.

SELECT RegistrationID, StudentID, ProgramID, Status
FROM Registrations
WHERE ProgramID = 203;


-- ==================================================
-- 7. FINAL VERIFICATION
-- ==================================================

-- Display all student records.

SELECT * FROM Students;

-- Display all training programme records.

SELECT * FROM TrainingPrograms;

-- Display all registration records.

SELECT * FROM Registrations;


-- ==================================================
-- END OF ACTIVITY 02
-- ==================================================