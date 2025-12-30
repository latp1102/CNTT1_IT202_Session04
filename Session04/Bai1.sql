CREATE DATABASE session04;
USE session04;

DROP TABLE IF EXISTS Result;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Teacher;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student(
    student_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    email VARCHAR(50) UNIQUE
);

CREATE TABLE Teacher(
    teacher_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE Course(
    course_id VARCHAR(20) PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    description TEXT,
    total_sessions INT CHECK(total_sessions > 0),
    teacher_id VARCHAR(20),
    FOREIGN KEY(teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment(
    student_id VARCHAR(20),
    course_id VARCHAR(20),
    enroll_date DATE NOT NULL,
    PRIMARY KEY(student_id, course_id),
    FOREIGN KEY(student_id) REFERENCES Student(student_id),
    FOREIGN KEY(course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result(
    student_id VARCHAR(20),
    course_id VARCHAR(20),
    mid_score FLOAT CHECK(mid_score >= 0 AND mid_score <= 10),
    final_score FLOAT CHECK(final_score >= 0 AND final_score <= 10),
    PRIMARY KEY(student_id, course_id),
    FOREIGN KEY(student_id, course_id) REFERENCES Enrollment(student_id, course_id)
);

INSERT INTO Student
VALUES ('SV001', 'Lê Văn A', '2003-05-10', 'a@gmail.com'),
       ('SV002', 'Lê Văn B', '2003-06-12', 'b@gmail.com'),
       ('SV003', 'Lê Văn C', '2003-07-15', 'c@gmail.com'),
       ('SV004', 'Nguyễn Văn D', '2003-08-20', 'd@gmail.com'),
       ('SV005', 'Trần Văn E', '2003-09-25', 'e@gmail.com');

INSERT INTO Teacher
VALUES ('GV01', 'Thầy An', 'an@gmail.com'),
       ('GV02', 'Cô Bình', 'binh@gmail.com'),
       ('GV03', 'Thầy Cường', 'cuong@gmail.com'),
       ('GV04', 'Cô Dung', 'dung@gmail.com'),
       ('GV05', 'Thầy Hải', 'hai@gmail.com');

INSERT INTO Course
VALUES ('C01', 'SQL', 'Cơ sở dữ liệu SQL', 15, 'GV01'),
       ('C02', 'Java', 'Lập trình Java', 20, 'GV02'),
       ('C03', 'Web', 'Thiết kế Web', 18, 'GV03'),
       ('C04', 'Python', 'Lập trình Python', 16, 'GV04'),
       ('C05', 'AI', 'Trí tuệ nhân tạo', 22, 'GV05');

INSERT INTO Enrollment
VALUES ('SV001', 'C01', '2025-01-10'),
       ('SV001', 'C02', '2025-01-10'),
       ('SV002', 'C01', '2025-01-11'),
       ('SV003', 'C03', '2025-01-12'),
       ('SV004', 'C04', '2025-01-13');

INSERT INTO Result
VALUES ('SV001', 'C01', 7.5, 8.5),
       ('SV001', 'C02', 6.0, 7.0),
       ('SV002', 'C01', 8.0, 8.0),
       ('SV003', 'C03', 7.0, 7.5),
       ('SV004', 'C04', 6.5, 7.0);

UPDATE Student
SET email = 'levana@gmail.com'
WHERE student_id = 'SV001';

UPDATE Course
SET description = 'SQL nâng cao'
WHERE course_id = 'C01';

UPDATE Result
SET final_score = '9.0'
WHERE student_id = 'SV001' AND course_id = 'C01';

DELETE FROM Result
WHERE student_id = 'SV001' AND course_id = 'C02';

DELETE FROM Enrollment
WHERE student_id = 'SV001' AND course_id = 'C02';

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;

