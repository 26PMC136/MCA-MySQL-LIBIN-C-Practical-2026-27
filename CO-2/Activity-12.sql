-- ============================================================================
-- Student Name    : LIBIN C
-- Register Number : 26PMC136
-- Programme       : Master of Computer Applications (MCA)
-- Module          : CO2 - DML Commands and Basic SELECT Statements
-- Activity        : Activity 12
-- Database        : college_db
-- Tables Used     : Students, TrainingPrograms, Registrations
-- Objective       : Retrieve and filter records using basic SELECT statements
--                   and conditional operators on college_db tables.
-- ============================================================================

USE college_db;

-- 1. Display current records in Students table
SELECT * FROM Students;

-- 2. Display current records in TrainingPrograms table
SELECT * FROM TrainingPrograms;

-- 3. Display current records in Registrations table
SELECT * FROM Registrations;

-- ============================================================================
-- Verification Queries
-- ============================================================================
-- Check total record counts
SELECT COUNT(*) AS Total_Students FROM Students;
SELECT COUNT(*) AS Total_Programs FROM TrainingPrograms;
SELECT COUNT(*) AS Total_Registrations FROM Registrations;