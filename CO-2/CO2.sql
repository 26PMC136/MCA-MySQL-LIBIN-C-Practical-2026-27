-- ==================================================
-- COLLEGE TRAINING AND PLACEMENT MANAGEMENT SYSTEM
-- DATABASE DESIGN AND IMPLEMENTATION
-- Student: LIBIN C
-- Register Number: 26PMC136
-- Programme: MCA
-- ==================================================


-- ==================================================
-- PROJECT: COLLEGE TRAINING AND PLACEMENT MANAGEMENT
-- DATABASE: college_db
-- MODULE: CO2 - DML COMMANDS AND BASIC SELECT
-- ==================================================


USE college_db;


-- ==================================================
-- 1. CREATE STUDENTS TABLE
-- ==================================================

CREATE TABLE IF NOT EXISTS Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2),
    City VARCHAR(50)
) ENGINE=InnoDB;


-- ==================================================
-- 2. CREATE TRAINING PROGRAMMES TABLE
-- ==================================================

CREATE TABLE IF NOT EXISTS TrainingPrograms (
    ProgramID INT PRIMARY KEY,
    ProgramName VARCHAR(100) NOT NULL,
    Trainer VARCHAR(100),
    Fee DECIMAL(10,2),
    Duration VARCHAR(30)
) ENGINE=InnoDB;


-- ==================================================
-- 3. CREATE REGISTRATIONS TABLE
-- ==================================================

CREATE TABLE IF NOT EXISTS Registrations (
    RegistrationID INT PRIMARY KEY,
    StudentID INT,
    ProgramID INT,
    RegistrationDate DATE,
    Status VARCHAR(20),
    Score DECIMAL(5,2),

    FOREIGN KEY (StudentID)
    REFERENCES Students(StudentID),

    FOREIGN KEY (ProgramID)
    REFERENCES TrainingPrograms(ProgramID)
) ENGINE=InnoDB;


-- ==================================================
-- 4. CREATE SCHOLARSHIP STUDENTS TABLE
-- ==================================================

CREATE TABLE IF NOT EXISTS ScholarshipStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100),
    Department VARCHAR(50),
    CGPA DECIMAL(3,2)
) ENGINE=InnoDB;


-- ==================================================
-- 5. DISPLAY ALL CO2 TABLES
-- ==================================================

SHOW TABLES;


-- ==================================================
-- 6. VERIFY TABLE STRUCTURES
-- ==================================================

DESC Students;

DESC TrainingPrograms;

DESC Registrations;

DESC ScholarshipStudents;


-- ==================================================
-- END OF DATABASE SETUP
-- ==================================================