USE online_course_db;

-- 10 Student records (students 109 and 110 have no enrollments to test LEFT JOIN)
INSERT INTO Student (student_id, student_name, department, email, admission_date) VALUES
(101, 'Arjun Kumar', 'CSE', 'arjun.kumar@college.edu', '2025-07-01'),
(102, 'Divya Bharathi', 'ECE', 'divya.b@college.edu', '2025-07-02'),
(103, 'Karthik Raja', 'IT', 'karthik.r@college.edu', '2025-07-03'),
(104, 'Meena Kumari', 'CSE', 'meena.k@college.edu', '2025-07-04'),
(105, 'Praveen Raj', 'MECH', 'praveen.r@college.edu', '2025-07-05'),
(106, 'Sneha Nair', 'ECE', 'sneha.nair@college.edu', '2025-07-06'),
(107, 'Vigneshwaran S', 'IT', 'vignesh.s@college.edu', '2025-07-07'),
(108, 'Keerthana M', 'CSE', 'keerthana.m@college.edu', '2025-07-08'),
(109, 'Surya Prakash', 'MECH', 'surya.p@college.edu', '2025-07-09'),
(110, 'Harini Devi', 'IT', 'harini.d@college.edu', '2025-07-10');

-- 5 Course records
INSERT INTO Course (course_id, course_name, category, course_fee) VALUES
(1, 'Core Java & Streams', 'Programming', 8500.00),
(2, 'SQL & Database Design', 'Database', 6000.00),
(3, 'Spring Boot Microservices', 'Backend', 15000.00),
(4, 'Cloud Fundamentals', 'Cloud', 22000.00),
(5, 'Git & DevOps Basics', 'Tools', 4500.00);

-- 15 Enrollment records
INSERT INTO Enrollment (enrollment_id, student_id, course_id, enrollment_date, status) VALUES
(1001, 101, 1, '2025-08-01', 'Enrolled'),
(1002, 101, 2, '2025-08-02', 'Completed'),
(1003, 101, 3, '2025-08-05', 'Enrolled'),
(1004, 102, 1, '2025-08-03', 'Completed'),
(1005, 102, 2, '2025-08-04', 'Enrolled'),
(1006, 103, 1, '2025-08-06', 'Enrolled'),
(1007, 103, 4, '2025-08-07', 'Enrolled'),
(1008, 104, 1, '2025-08-08', 'Completed'),
(1009, 104, 2, '2025-08-09', 'Enrolled'),
(1010, 104, 3, '2025-08-10', 'Enrolled'),
(1011, 105, 2, '2025-08-11', 'Enrolled'),
(1012, 106, 1, '2025-08-12', 'Completed'),
(1013, 106, 5, '2025-08-13', 'Enrolled'),
(1014, 107, 3, '2025-08-14', 'Enrolled'),
(1015, 108, 4, '2025-08-15', 'Cancelled');

-- 15 Payment records
INSERT INTO Payment (payment_id, enrollment_id, amount, payment_date, payment_status) VALUES
(5001, 1001, 8500.00, '2025-08-01', 'Successful'),
(5002, 1002, 6000.00, '2025-08-02', 'Successful'),
(5003, 1003, 15000.00, NULL, 'Pending'),
(5004, 1004, 8500.00, '2025-08-03', 'Successful'),
(5005, 1005, 6000.00, '2025-08-04', 'Successful'),
(5006, 1006, 8500.00, NULL, 'Pending'),
(5007, 1007, 22000.00, '2025-08-07', 'Successful'),
(5008, 1008, 8500.00, '2025-08-08', 'Successful'),
(5009, 1009, 6000.00, '2025-08-09', 'Failed'),
(5010, 1010, 15000.00, '2025-08-10', 'Successful'),
(5011, 1011, 6000.00, NULL, 'Pending'),
(5012, 1012, 8500.00, '2025-08-12', 'Successful'),
(5013, 1013, 4500.00, '2025-08-13', 'Successful'),
(5014, 1014, 15000.00, '2025-08-14', 'Successful'),
(5015, 1015, 22000.00, '2025-08-15', 'Failed');
