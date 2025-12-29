CREATE DATABASE mon_hocc;
DROP TABLE IF EXISTS Subjects;
USE mon_hocc;

CREATE TABLE Subjects(
	Subject_id INT PRIMARY KEY,
    Subject_name VARCHAR(100) NOT NULL,
    Credit INT CHECK(Credit > 0)
);

INSERT INTO Subjects(Subject_id, Subject_name, Credit)
VALUES ('1', 'Đại số', '2'),
('2', 'Ngữ Văn', '3'),
('3', 'Tiếng Anh', '4');

UPDATE Subjects
SET Credit = '5'
WHERE Subject_id = '1';

UPDATE Subjects
SET Subject_name = 'Tin Học'
WHERE Subject_id = '3';

SELECT * FROM Subjects;