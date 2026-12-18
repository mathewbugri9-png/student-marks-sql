-- Project: Student Marks SQL (JOINs)
-- NOTE: The Attendance numbers are made-up sample data for practice.

DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS NOSTA;

CREATE TABLE NOSTA (
  StudentNo INTEGER PRIMARY KEY,
  FullName TEXT,
  Exercise1 INTEGER,
  Exercise2 INTEGER,
  Exercise3 INTEGER,
  Assign1 INTEGER,
  Assign2 INTEGER,
  IndividualP INTEGER,
  GroupWork INTEGER,
  Portfolio INTEGER,
  Midsem INTEGER,
  Exam INTEGER
);

INSERT INTO NOSTA (StudentNo, FullName, Assign1, Portfolio, Midsem)
VALUES
(1, 'Student 1', 18, NULL, 15),
(2, 'Student 2', 20, NULL, 16),
(3, 'Student 3', NULL, NULL, NULL),
(4, 'Student 4', 20, NULL, 9),
(5, 'Student 5', 18, NULL, 9),
(6, 'Student 6', 18, NULL, 12),
(7, 'Student 7', 20, NULL, 9),
(8, 'Student 8', 18, NULL, 9),
(9, 'Student 9', 20, NULL, 3),
(10, 'Student 10', 18, NULL, 4),
(11, 'Student 11', 18, NULL, 10),
(12, 'Student 12', 18, NULL, 5),
(13, 'Student 13', NULL, NULL, 7),
(14, 'Student 14', 20, NULL, 5),
(15, 'Student 15', 18, NULL, 7),
(16, 'Student 16', 16, 10, 10),
(17, 'Student 17', 20, NULL, 13),
(18, 'Student 18', 18, 10, 10),
(19, 'Student 19', 12, NULL, 12),
(20, 'Student 20', 18, 12, 12),
(21, 'Student 21', 18, 13, 13),
(22, 'Student 22', 20, 15, 15),
(23, 'Student 23', 18, 16, 16),
(24, 'Student 24', 18, NULL, 12),
(25, 'Student 25', 18, NULL, 9),
(26, 'Student 26', 20, 17, 17),
(27, 'Student 27', 18, 13, 13),
(28, 'Student 28', 18, 8, 8),
(29, 'Student 29', 16, 17, 17),
(30, 'Student 30', 18, 8, 8),
(31, 'Student 31', 20, 14, 14),
(32, 'Student 32', 20, NULL, 8),
(33, 'Student 33', NULL, NULL, NULL),
(34, 'Student 34', 18, NULL, 20),
(35, 'Student 35', 18, NULL, 7),
(36, 'Student 36', 18, NULL, 13),
(37, 'Student 37', NULL, NULL, NULL),
(38, 'Student 38', 20, NULL, 20),
(39, 'Student 39', 18, NULL, 8),
(40, 'Student 40', 20, NULL, 8),
(41, 'Student 41', 20, NULL, 15),
(42, 'Student 42', 18, NULL, 15),
(43, 'Student 43', 18, NULL, 12),
(44, 'Student 44', 18, NULL, 20),
(45, 'Student 45', 18, NULL, 16),
(46, 'Student 46', 18, NULL, 3),
(47, 'Student 47', 20, NULL, 21),
(48, 'Student 48', 20, NULL, 20),
(49, 'Student 49', 20, NULL, 12),
(50, 'Student 50', 20, NULL, 17),
(51, 'Student 51', NULL, NULL, 2),
(52, 'Student 52', NULL, NULL, NULL),
(53, 'Student 53', 20, NULL, 9),
(54, 'Student 54', NULL, NULL, 18),
(55, 'Student 55', 20, NULL, 13),
(56, 'Student 56', NULL, NULL, 14),
(57, 'Student 57', 18, NULL, 6),
(58, 'Student 58', 18, NULL, 8),
(59, 'Student 59', 20, NULL, 14),
(60, 'Student 60', 18, NULL, NULL),
(61, 'Student 61', 18, NULL, 5),
(62, 'Student 62', 20, NULL, 7),
(63, 'Student 63', 18, NULL, 3),
(64, 'Student 64', NULL, NULL, NULL);

CREATE TABLE Attendance (
  StudentNo INTEGER,
  ClassesAttended INTEGER,
  ClassesTotal INTEGER
);

INSERT INTO Attendance (StudentNo, ClassesAttended, ClassesTotal)
VALUES
(1, 10, 10),
(2, 9, 10),
(4, 7, 10),
(5, 10, 10),
(6, 8, 10),
(9, 4, 10),
(10, 6, 10),
(12, 5, 10),
(20, 9, 10),
(70, 10, 10);

-- 1. INNER JOIN: only students found in both tables (9 rows)
SELECT n.FullName, n.Midsem, a.ClassesAttended
FROM NOSTA n
INNER JOIN Attendance a ON n.StudentNo = a.StudentNo;

-- 2. LEFT JOIN: all 64 students, blank where no attendance record
SELECT n.FullName, n.Midsem, a.ClassesAttended
FROM NOSTA n
LEFT JOIN Attendance a ON n.StudentNo = a.StudentNo;

-- 3. Students with no attendance record (55 rows)
SELECT n.StudentNo, n.FullName
FROM NOSTA n
LEFT JOIN Attendance a ON n.StudentNo = a.StudentNo
WHERE a.StudentNo IS NULL;

-- 4. Attendance percentage for each student
SELECT n.FullName,
       n.Midsem,
       ROUND(100.0 * a.ClassesAttended / a.ClassesTotal, 1) AS AttendancePercent
FROM NOSTA n
INNER JOIN Attendance a ON n.StudentNo = a.StudentNo
ORDER BY AttendancePercent DESC;

-- 5. Low attendance AND low Midsem (Students 9, 10 and 12)
SELECT n.FullName, n.Midsem, a.ClassesAttended
FROM NOSTA n
INNER JOIN Attendance a ON n.StudentNo = a.StudentNo
WHERE a.ClassesAttended < 7
  AND n.Midsem < 10;

-- 6. Attendance records with no matching student (finds Student 70)
SELECT a.StudentNo, a.ClassesAttended
FROM Attendance a
LEFT JOIN NOSTA n ON a.StudentNo = n.StudentNo
WHERE n.StudentNo IS NULL;