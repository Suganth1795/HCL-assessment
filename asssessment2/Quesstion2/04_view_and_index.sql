USE online_course_db;

-- View showing student name, course name, enrollment date, and payment status
CREATE OR REPLACE VIEW vw_student_enrollment_payment AS
SELECT
    s.student_name,
    c.course_name,
    e.enrollment_date,
    p.payment_status
FROM Student s
INNER JOIN Enrollment e ON s.student_id = e.student_id
INNER JOIN Course c ON e.course_id = c.course_id
LEFT JOIN Payment p ON e.enrollment_id = p.enrollment_id;

SELECT * FROM vw_student_enrollment_payment;

-- Index on Enrollment(student_id) to speed up student enrollment lookups
CREATE INDEX idx_enrollment_student ON Enrollment(student_id);

SHOW INDEX FROM Enrollment;
