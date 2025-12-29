CREATE database quan_ly_sinh_vien;
USE quan_ly_sinh_vien;
CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);

INSERT INTO Student (student_id, full_name, date_of_birth, email)
VALUES
('SV01', 'Nguyen Van A', '2002-01-15', 'a@gmail.com'),
('SV02', 'Tran Thi B', '2001-09-20', 'b@gmail.com'),
('SV03', 'Le Van C', '2002-05-10', 'c@gmail.com'),
('SV05', 'Le Van D', '2004-05-30', 'd@gmail.com');

SELECT * FROM Student;
SELECT student_id, full_name FROM Student;

UPDATE Student SET email = 'lvc@gmail.com' WHERE student_id = 'SV01';
UPDATE Student SET date_of_birth = '2006-08-29' WHERE student_id = 'SV02';
DELETE FROM Student WHERE student_id = 'SV05';
SELECT * FROM Student;
-- Môn Học
CREATE TABLE Subject (
subject_id varchar(10) primary key,
subject_name varchar(50) ,
credit int CHECK (credit > 0)
);

INSERT INTO Subject (subject_id, subject_name, credit)
VALUES
('MH01', 'Co so du lieu', 3),
('MH02', 'Lap trinh Java', 4),
('MH03', 'Mang may tinh', 3);

UPDATE Subject
SET subject_name = 'Lap trinh Java nang cao'
WHERE subject_id = 'MH02';

Select * from Subject;

-- Đăng ký môn học
CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    enroll_date DATE,
    PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_enroll_subject
        FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Enrollment (student_id, subject_id, enroll_date)
VALUES
('SV01', 'MH01', '2024-09-01'),
('SV01', 'MH02', '2024-09-01'),
('SV02', 'MH01', '2024-09-02');

SELECT * FROM Enrollment;

SELECT * FROM Enrollment WHERE student_id = 'SV01';

SELECT * FROM Enrollment WHERE student_id = 'SV02';
-- QUẢN LÝ ĐIỂM
CREATE TABLE Score (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_score_student
        FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_score_subject
        FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

INSERT INTO Score (student_id, subject_id, mid_score, final_score)
VALUES
('SV01', 'MH01', 7.5, 8.0),
('SV02', 'MH01', 6.5, 7.0),
('SV01', 'MH02', 8.0, 9.0);

UPDATE Score SET final_score = 8.5 WHERE student_id = 'SV02' AND subject_id = 'MH01';

SELECT * FROM Score;

SELECT * FROM Score WHERE final_score >= 8;





