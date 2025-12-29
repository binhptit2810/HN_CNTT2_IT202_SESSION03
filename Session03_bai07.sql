CREATE DATABASE sesion03_bai07;
USE sesion03_bai07;

DROP TABLE IF EXISTS Score;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);
INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
(1, 'Nguyen Van An', '2004-05-12', 'an.nguyen@gmail.com'),
(2, 'Tran Thi Binh', '2003-09-20', 'binh.tran@gmail.com');
CREATE TABLE Subject (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(100) NOT NULL,
    credit INT CHECK (credit > 0)
);
INSERT INTO Subject (subject_id, subject_name, credit)
VALUES
(1, 'Co so du lieu', 3),
(2, 'Lap trinh C', 4),
(3, 'Nhap mon cong nghe phan mem', 3);
CREATE TABLE Enrollment (
    student_id INT,
    subject_id INT,
    enroll_date DATE,
    PRIMARY KEY (student_id, subject_id)
);
CREATE TABLE Score (
    student_id INT,
    subject_id INT,
    mid_score FLOAT CHECK (mid_score >= 0 AND mid_score <= 10),
    final_score FLOAT CHECK (final_score >= 0 AND final_score <= 10),
    PRIMARY KEY (student_id, subject_id)
);
INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
(3, 'Le Minh Khang', '2004-08-15', 'khang.le@gmail.com');
INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
(3, 1, '2025-01-15'),
(3, 2, '2025-01-16'),
(3, 3, '2025-01-17');
INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
(3, 1, 7.0, 8.0),
(3, 2, 6.5, 7.5);
UPDATE Score
SET final_score = 8.5
WHERE student_id = 3 AND subject_id = 2;
DELETE FROM Enrollment
WHERE student_id = 3 AND subject_id = 3;
SELECT * FROM Student;
SELECT * FROM Score;
