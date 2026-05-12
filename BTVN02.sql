
CREATE DATABASE HospitalDB;
USE HospitalDB;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY AUTO_INCREMENT,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT
);

DELIMITER $$

CREATE PROCEDURE InsertPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
    
        INSERT INTO Patients(Full_Name, Phone, Age)
        VALUES (
            CONCAT('Patient_', i),
            CONCAT('090', LPAD(i, 7, '0')),
            FLOOR(18 + (RAND() * 60))
        );

        SET i = i + 1;
        
    END WHILE;

END $$

DELIMITER ;

CALL InsertPatients();

SELECT COUNT(*) FROM Patients;

SELECT * 
FROM Patients
WHERE Phone = '0900500000';

EXPLAIN
SELECT * 
FROM Patients
WHERE Phone = '0900500000';

CREATE INDEX idx_phone
ON Patients(Phone);

DROP INDEX idx_phone ON Patients;

DELIMITER $$

CREATE PROCEDURE Insert1000_NoIndex()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO
    
        INSERT INTO Patients(Full_Name, Phone, Age)
        VALUES (
            CONCAT('Test_', i),
            CONCAT('099', LPAD(i, 7, '0')),
            25
        );

        SET i = i + 1;
        
    END WHILE;

END $$

DELIMITER ;

CALL Insert1000_NoIndex();

-- Nhận xét
/*
Trước khi tạo INDEX:
Truy vấn tìm kiếm theo Phone chậm.
Database phải quét toàn bộ bảng (Full Table Scan).
Sau khi tạo INDEX:
Tốc độ SELECT tăng đáng kể.
Database tìm kiếm trực tiếp qua Index.
Tuy nhiên:
Khi INSERT dữ liệu mới, hệ thống phải cập nhật thêm cấu trúc Index.
Vì vậy tốc độ ghi dữ liệu chậm hơn một chút.
*/
