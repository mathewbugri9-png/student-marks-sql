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
(8, 'Student 8', 18, N