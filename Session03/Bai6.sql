CREATE DATABASE diem;
USE diem;

DROP TABLE IF EXISTS Score; 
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

CREATE TABLE Score(
	MaSV VARCHAR(20),
    MaMH INT,
    DiemGK INT CHECK(DiemGK >= 0 AND DiemGK <= 10),
    DiemCK INT CHECK(DiemCK >= 0 AND DiemCK <= 10),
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

INSERT INTO Score
VALUES('SV001', 1,6,7),
('SV002', 2,7,6);

UPDATE Score
SET DiemCK = 8
WHERE MaSV = 'SV001' AND MaMH = 1;
SELECT * FROM Score;
SELECT * FROM Score
WHERE DiemCK >= 8;

