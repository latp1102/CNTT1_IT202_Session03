CREATE DATABASE sinh_vien;
USE sinh_vien;

DROP TABLE IF EXISTS Enrollment; 
DROP TABLE IF EXISTS Subjects;
DROP TABLE IF EXISTS Student;

CREATE TABLE Student(
	MaSV VARCHAR(20) PRIMARY KEY,
    HoTenSV NVARCHAR(100) NOT NULL,
    NgaySinh DATE,
    Email VARCHAR(100) UNIQUE
);

CREATE TABLE Subjects(
	MaMH INT PRIMARY KEY,
    TenMH VARCHAR(100) NOT NULL,
    SoTinChi INT CHECK(SoTinChi > 0)
);

CREATE TABLE Enrollment(
	MaSV VARCHAR(20),
    MaMH INT,
    NgayDK DATE,
    PRIMARY KEY(MaSV, MaMH),
    FOREIGN KEY(MaSV) REFERENCES Student(MaSV),
    FOREIGN KEY(MaMH) REFERENCES Subjects(MaMH)
);

INSERT INTO Student(MaSV, HoTenSV, NgaySinh, Email)
VALUES('SV001', 'Lê Văn A', '2001-10-10', 'lavana@gmai.com'),
('SV002', 'Lê Văn B', '2001-11-11', 'lavanb@gmai.com');

INSERT INTO Subjects(MaMH,TenMH, SoTinChi)
VALUES (1, 'Đại số', 2),
(2, 'Ngữ Văn', 3);

INSERT INTO Enrollment VALUES
('SV001', 1, '2025-01-05'),
('SV002', 2, '2025-01-06');
SELECT * FROM Enrollment;
SELECT * FROM Student
WHERE MaSV = 'SV002';

