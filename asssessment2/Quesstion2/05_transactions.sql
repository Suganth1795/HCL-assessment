USE online_course_db;

-- Transaction 1: COMMIT example (adding a new student)
START TRANSACTION;

INSERT INTO Student (student_id, student_name, department, email, admission_date)
VALUES (111, 'Ramesh Babu', 'CSE', 'ramesh.b@college.edu', '2025-07-15');

COMMIT;

SELECT * FROM Student WHERE student_id = 111;

-- Transaction 2: ROLLBACK example (reverting an accidental department update)
START TRANSACTION;

UPDATE Student
SET department = 'CIVIL'
WHERE student_id = 111;

SELECT * FROM Student WHERE student_id = 111;

ROLLBACK;

-- Department remains 'CSE' after rollback
SELECT * FROM Student WHERE student_id = 111;

-- Clean up sample row
DELETE FROM Student WHERE student_id = 111;
