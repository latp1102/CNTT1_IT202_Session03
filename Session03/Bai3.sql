CREATE DATABASE sinh_vien;
USE sinh_vien;
DROP TABLE IF EXISTS Student;
CREATE TABLE Student(
	MaSV VARCHAR(20) PRIMARY KEY,
    HoTenSV NVARCHAR(100) NOT NULL,
    NgaySinh DATE,
    Email VARCHAR(100) UNIQUE
);

INSERT INTO Student(MaSV, HoTenSV, NgaySinh, Email)
VALUES ('SV001', 'Lê Văn A', '2003-01-10', 'levana@gmail.com'),
('SV002', 'Lê Văn B', '2002-02-11', 'levanb@gmail.com'),
('SV003', 'Lê Văn C', '2001-03-12', 'levanc@gmail.com');

UPDATE Student
SET Email = 'nguyenvanc@gmail.com'
WHERE MaSV = 'SV003';
UPDATE Student
SET NgaySinh = '2002-12-25'
WHERE MaSV = 'SV001';

DELETE FROM Student
WHERE MaSV = 'SV002';

SELECT * FROM Student;