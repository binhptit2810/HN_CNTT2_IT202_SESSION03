CREATE DATABASE session03_bai02;
USE session03_bai02;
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
(3, 'Le Hoang Cuong', '2004-01-08', 'cuong.le@gmail.com');

SELECT * FROM Student;

SELECT student_id, full_name
FROM Student;
