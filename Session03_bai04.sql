CREATE DATABASE session03_bai04;
USE session03_bai04;

DROP TABLE IF EXISTS Subject;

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
UPDATE Subject
SET credit = 5
WHERE subject_id = 2;
UPDATE Subject
SET subject_name = 'Lap trinh C nang cao'
WHERE subject_id = 2;

SELECT * FROM Subject;
