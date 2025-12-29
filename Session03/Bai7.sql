CREATE DATABASE sinh_vien;
USE sinh_vien;

DROP TABLE IF EXISTS Score;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Subject;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student(
    Student_id VARCHAR(20) PRIMARY KEY,
    Student_name VARCHAR(20) NOT NULL,
    Student_email VARCHAR(50) UNIQUE
);

CREATE TABLE Subject(
    Subject_id INT PRIMARY KEY,
    Subject_name VARCHAR(20) NOT NULL,
    Subject_credit INT CHECK (Subject_credit > 0)
);

CREATE TABLE Enrollment(
    Student_id VARCHAR(20),
    Subject_id INT,
    Subject_date DATE,
    PRIMARY KEY (Student_id, Subject_id),
    FOREIGN KEY (Student_id) REFERENCES Student(Student_id),
    FOREIGN KEY (Subject_id) REFERENCES Subject(Subject_id)
);

CREATE TABLE Score(
    Student_id VARCHAR(20),
    Subject_id INT,
    Score_value FLOAT CHECK (Score_value BETWEEN 0 AND 10),
    PRIMARY KEY (Student_id, Subject_id),
    FOREIGN KEY (Student_id) REFERENCES Student(Student_id),
    FOREIGN KEY (Subject_id) REFERENCES Subject(Subject_id)
);

INSERT INTO Student
VALUES
    ('SV001', 'Lê Văn A', 'levana@gmail.com'),                    ('SV002', 'Lê Văn B', 'levanb@gmail.com'),
    ('SV003', 'Lê Văn C', 'levanc@gmail.com'),
    ('SV004', 'Nguyễn Văn D', 'nguyenvand@gmail.com');

INSERT INTO Subject
VALUES
    (101, 'SQL', 3),
    (102, 'Java', 4),
    (103, 'Web', 3);

INSERT INTO Enrollment
VALUES
    ('SV001', 101, '2025-01-10'),
    ('SV002', 102, '2025-01-10'),
    ('SV004', 101, '2025-01-10'),
    ('SV004', 102, '2025-01-10');

-- 10. Thêm điểm (KHÔNG LỖI)
INSERT INTO Score
VALUES
    ('SV004', 101, 8.5),
    ('SV004', 102, 7.0);

UPDATE Student
SET Student_email = 'nguyenvana@gmail.com'
WHERE Student_id = 'SV001';

UPDATE Score
SET Score_value = 8
WHERE Student_id = 'SV004'
  AND Subject_id = 101;

DELETE FROM Score
WHERE Student_id = 'SV004'
  AND Subject_id = 102;

DELETE FROM Enrollment
WHERE Student_id = 'SV004'
  AND Subject_id = 102;

SELECT * FROM Student;
SELECT * FROM Subject;
