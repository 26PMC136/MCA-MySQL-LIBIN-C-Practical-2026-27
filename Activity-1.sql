-- ==================================================
-- COLLEGE TRAINING AND PLACEMENT MANAGEMENT SYSTEM
-- DML COMMANDS AND BASIC SELECT STATEMENTS
-- Student: LIBIN C
-- Register Number: 26PMC136
-- Programme: Master of Computer Applications (MCA)
-- ==================================================


-- ==================================================
-- PROJECT: COLLEGE TRAINING AND PLACEMENT MANAGEMENT
-- DATABASE: college_db
-- ACTIVITY: 01 - INSERTING RECORDS INTO TABLES
-- ==================================================


USE college_db;


-- ==================================================
-- OBJECTIVE:
-- To insert student details, training programme
-- details and student registration records.
-- ==================================================


-- ==================================================
-- 1. INSERT STUDENT RECORDS
-- ==================================================

INSERT INTO Students
(StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES
(101, 'Arun Kumar', 'Male', 'MCA', 2, 8.50, 'Kottayam'),
(102, 'Anjali', 'Female', 'MBA', 2, 9.00, 'Idukki'),
(103, 'Rahul', 'Male', 'BCA', 4, 7.20, 'Ernakulam'),
(104, 'Meera', 'Female', 'MCA', 2, 8.80, 'Kottayam'),
(105, 'Vishnu', 'Male', 'BBA', 4, 6.50, 'Munnar'),
(106, 'Sneha', 'Female', 'MBA', 3, 8.20, 'Idukki'),
(107, 'Ajay', 'Male', 'BCA', 2, 5.80, 'Kochi'),
(108, 'Divya', 'Female', 'MCA', 4, 9.20, 'Alappuzha'),
(109, 'Kiran', 'Male', 'BBA', 3, 7.50, 'Kottayam'),
(110, 'Priya', 'Female', 'MCA', 2, 8.00, 'Ernakulam');


-- ==================================================
-- 2. INSERT TRAINING PROGRAMME RECORDS
-- ==================================================

INSERT INTO TrainingPrograms
(ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES
(201, 'Python Programming', 'John Mathew', 5000.00, '30 Days'),
(202, 'Java Full Stack', 'David Thomas', 8000.00, '45 Days'),
(203, 'Web Development', 'Anu Joseph', 4500.00, '30 Days'),
(204, 'Data Science', 'John Mathew', 10000.00, '60 Days');


-- ==================================================
-- 3. INSERT STUDENT REGISTRATION RECORDS
-- ==================================================

INSERT INTO Registrations
(RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES
(301, 101, 201, '2026-12-01', 'Registered', NULL),
(302, 102, 202, '2026-12-02', 'Completed', 85),
(303, 103, 203, '2026-12-03', 'Registered', NULL),
(304, 104, 201, '2026-12-04', 'Completed', 90),
(305, 105, 204, '2026-12-05', 'Cancelled', NULL),
(306, 106, 202, '2026-12-06', 'Completed', 78),
(307, 107, 203, '2026-12-07', 'Registered', NULL),
(308, 108, 204, '2026-12-08', 'Completed', 95),
(309, 109, 201, '2026-12-09', 'Cancelled', NULL),
(310, 110, 202, '2026-12-10', 'Registered', NULL),
(311, 101, 203, '2026-12-11', 'Completed', 88),
(312, 104, 204, '2026-12-12', 'Registered', NULL);


-- ==================================================
-- 4. DISPLAY STUDENT RECORDS
-- ==================================================

SELECT * FROM Students;


-- ==================================================
-- 5. DISPLAY TRAINING PROGRAMME RECORDS
-- ==================================================

SELECT * FROM TrainingPrograms;


-- ==================================================
-- 6. DISPLAY REGISTRATION RECORDS
-- ==================================================

SELECT * FROM Registrations;


-- ==================================================
-- 7. VERIFY TOTAL NUMBER OF RECORDS
-- ==================================================

SELECT COUNT(*) AS Total_Students
FROM Students;

SELECT COUNT(*) AS Total_Training_Programs
FROM TrainingPrograms;

SELECT COUNT(*) AS Total_Registrations
FROM Registrations;


-- ==================================================
-- 8. VERIFY REGISTRATION STATUS
-- ==================================================

SELECT Status, COUNT(*) AS Total
FROM Registrations
GROUP BY Status;


-- ==================================================
-- END OF ACTIVITY 01
-- ==================================================
