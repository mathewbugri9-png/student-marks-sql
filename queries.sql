-- Project: Student Marks SQL
-- Drops old objects, rebuilds the NOSTA table, then runs the queries

DROP VIEW IF EXISTS StudentGrades;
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
(3, 'Student 3'