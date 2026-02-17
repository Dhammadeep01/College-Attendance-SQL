/* =====================================
   EASY COLLEGE ATTENDANCE SYSTEM (SQL)
   ALL CODE IN ONE FRAME
   ===================================== */

-- Create Database
CREATE DATABASE attendance_db;
USE attendance_db;

-- Create Students Table
CREATE TABLE students (
    sid INT PRIMARY KEY,
    name VARCHAR(50)
);

-- Create Attendance Table
CREATE TABLE attendance (
    sid INT,
    date DATE,
    status VARCHAR(10),
    FOREIGN KEY (sid) REFERENCES students(sid)
);

-- Insert Students
INSERT INTO students VALUES
(1, 'Amit'),
(2, 'Rohit'),
(3, 'Sneha');

-- Insert Attendance
INSERT INTO attendance VALUES
(1, '2025-02-15', 'Present'),
(2, '2025-02-15', 'Absent'),
(3, '2025-02-15', 'Present');

-- Show All Students
SELECT * FROM students;

-- Show Attendance with Names
SELECT s.name, a.date, a.status
FROM students s
JOIN attendance a ON s.sid = a.sid;

-- Find Absent Students
SELECT s.name
FROM students s
JOIN attendance a ON s.sid = a.sid
WHERE a.status = 'Absent';

-- Count Present Students
SELECT COUNT(*) AS Present_Students
FROM attendance
WHERE status = 'Present';
