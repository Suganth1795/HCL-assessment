USE online_course_db;

-- 1. Retrieve students belonging to a particular department (CSE)
SELECT student_id, student_name, department, email, admission_date
FROM Student
WHERE department = 'CSE';

-- 2. Display courses with fees between 5,000 and 20,000
SELECT course_id, course_name, category, course_fee
FROM Course
WHERE course_fee BETWEEN 5000 AND 20000;

-- 3. Retrieve students enrolled in multiple courses using INNER JOIN
SELECT s.student_id, s.student_name, COUNT(e.enrollment_id) AS total_courses
FROM Student s
INNER JOIN Enrollment e ON s.student_id = e.student_id
GROUP BY s.student_id, s.student_name
HAVING COUNT(e.enrollment_id) > 1;

-- 4. Display all students, including those not enrolled in any course, using LEFT JOIN
SELECT s.student_id, s.student_name, s.department, e.enrollment_id, c.course_name
FROM Student s
LEFT JOIN Enrollment e ON s.student_id = e.student_id
LEFT JOIN Course c ON e.course_id = c.course_id
ORDER BY s.student_id;

-- 5. Course-wise enrollment report using GROUP BY and COUNT()
SELECT c.course_id, c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM Course c
LEFT JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY enrollment_count DESC;

-- 6. Courses having more than 3 enrollments using HAVING
SELECT c.course_id, c.course_name, COUNT(e.enrollment_id) AS enrollment_count
FROM Course c
INNER JOIN Enrollment e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.enrollment_id) > 3;

-- 7. Total revenue collected from successful payments using SUM()
SELECT SUM(amount) AS total_successful_revenue
FROM Payment
WHERE payment_status = 'Successful';

-- 8. Students who have enrolled but not completed payment
SELECT s.student_id, s.student_name, c.course_name, e.enrollment_id, p.payment_status
FROM Student s
INNER JOIN Enrollment e ON s.student_id = e.student_id
INNER JOIN Course c ON e.course_id = c.course_id
LEFT JOIN Payment p ON e.enrollment_id = p.enrollment_id
WHERE p.payment_status IS NULL OR p.payment_status <> 'Successful';
