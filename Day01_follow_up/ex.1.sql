USE college_db;

-- Step 1: Find Arun Kumar
SELECT * FROM student
WHERE student_name = 'Arun Kumar';

-- Step 2: Update department ID
UPDATE student
SET department_id = 2
WHERE student_id = 1;

-- Step 3: Verify updated record
SELECT * FROM student
WHERE student_id = 1;