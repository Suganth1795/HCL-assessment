# Question 2 – Online Course Enrollment and Analytics Management System

SQL scripts for managing student registrations, courses, enrollments, and payments in MySQL.

## Files

- `01_create_tables.sql` – Creates `online_course_db` and the `Student`, `Course`, `Enrollment`, and `Payment` tables with primary keys, foreign keys, `UNIQUE`, and `CHECK` constraints.
- `02_insert_data.sql` – Inserts 10 students, 5 courses, 15 enrollments, and 15 payment records.
- `03_queries.sql` – Runs queries for department filtering, fee range (`BETWEEN`), multi-course students (`INNER JOIN`), all students (`LEFT JOIN`), course enrollment counts (`GROUP BY`, `HAVING`), total revenue (`SUM`), and pending/failed payments.
- `04_view_and_index.sql` – Creates `vw_student_enrollment_payment` view and `idx_enrollment_student` index.
- `05_transactions.sql` – Demonstrates `COMMIT` and `ROLLBACK`.

## Execution Order

Run the scripts in order in MySQL Workbench or `mysql` CLI:

1. `01_create_tables.sql`
2. `02_insert_data.sql`
3. `03_queries.sql`
4. `04_view_and_index.sql`
5. `05_transactions.sql`
