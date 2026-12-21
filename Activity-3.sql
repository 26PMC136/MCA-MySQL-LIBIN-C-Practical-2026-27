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
-- ACTIVITY: 03 - DELETING RECORDS
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To delete selected registration records, remove
-- cancelled registrations and understand foreign
-- key constraints and referential integrity.
-- ==================================================


-- ==================================================
-- 1. DELETE A REGISTRATION USING REGISTRATION ID
-- ==================================================

-- Delete registration with RegistrationID 301.

DELETE FROM Registrations
WHERE RegistrationID = 301;

-- Verify deletion.

SELECT * FROM Registrations
WHERE RegistrationID = 301;


-- ==================================================
-- 2. DELETE ALL CANCELLED REGISTRATIONS
-- ==================================================

-- Remove all registrations having Cancelled status.

DELETE FROM Registrations
WHERE Status = 'Cancelled'
AND RegistrationID > 0;

-- Verify deletion of cancelled registrations.

SELECT * FROM Registrations
WHERE Status = 'Cancelled';


-- ==================================================
-- 3. DELETE REGISTRATIONS BELONGING TO
--    A PARTICULAR TRAINING PROGRAMME
-- ==================================================

-- Delete all registrations belonging to
-- training programme with ProgramID 203.

DELETE FROM Registrations
WHERE ProgramID = 203;

-- Verify deletion.

SELECT * FROM Registrations
WHERE ProgramID = 203;


-- ==================================================
-- 4. VERIFY REMAINING REGISTRATION RECORDS
-- ==================================================

-- Display all remaining registration records.

SELECT * FROM Registrations;

-- Display total remaining registrations.

SELECT COUNT(*) AS Remaining_Registrations
FROM Registrations;


-- ==================================================
-- 5. TEST REFERENTIAL INTEGRITY CONSTRAINT
-- ==================================================

-- Attempt to delete student with StudentID 102.
-- This student has an associated registration.
-- MySQL should reject the deletion because of
-- the foreign key constraint.

DELETE FROM Students
WHERE StudentID = 102;

-- Verify that the student record still exists.

SELECT * FROM Students
WHERE StudentID = 102;


-- ==================================================
-- 6. FINAL VERIFICATION
-- ==================================================

-- Display all remaining student records.

SELECT * FROM Students;

-- Display all remaining training programmes.

SELECT * FROM TrainingPrograms;

-- Display all remaining registrations.

SELECT * FROM Registrations;


-- ==================================================
-- END OF ACTIVITY 03
-- ==================================================
