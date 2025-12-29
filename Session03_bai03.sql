CREATE DATABASE session03_bai03;
USE session03_bai03;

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
(2, 'Tran Thi Binh', '2003-09-20', 'binh.tran@gmail.com'),
(3, 'Le Hoang Cuong', '2004-01-08', 'cuong.le@gmail.com'),
(5, 'Pham Minh Duc', '2004-03-15', 'duc.pham@gmail.com');
UPDATE Student
SET email = 'cuong.le_new@gmail.com'
WHERE student_id = 3;
UPDATE Student
SET date_of_birth = '2003-10-01'
WHERE student_id = 2;
DELETE FROM Student
WHERE student_id = 5;

SELECT * FROM Student;
