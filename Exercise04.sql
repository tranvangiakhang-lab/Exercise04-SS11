CREATE DATABASE ClinicLookupDB;
USE ClinicLookupDB;

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    total_debt DECIMAL(10,2) DEFAULT 0
);

INSERT INTO Patients (full_name, phone, total_debt)
VALUES
('Nguyen Van A', '0901111111', 500000),
('Tran Thi B', '0902222222', 250000),
('Le Van C', '0903333333', 0);

DROP PROCEDURE IF EXISTS GetPatientDebt;

DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT p_total_debt DECIMAL(10,2),
    OUT p_message VARCHAR(100)
)
BEGIN
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
    
        SET p_total_debt = 0;
        SET p_message = 'Loi: Phai nhap ID hoac Phone';
        
    ELSE
    
        SELECT total_debt
        INTO p_total_debt
        FROM Patients
        WHERE patient_id = p_patient_id
           OR phone = p_phone
        LIMIT 1;

        IF p_total_debt IS NULL THEN
        
            SET p_total_debt = 0;
            SET p_message = 'Khong tim thay benh nhan';
            
        ELSE
        
            SET p_message = 'Tra cuu thanh cong';
            
        END IF;
        
    END IF;
END //

DELIMITER ;

CALL GetPatientDebt(1, NULL, @debt, @message);
SELECT @debt AS total_debt, @message AS message;

CALL GetPatientDebt(NULL, '0902222222', @debt, @message);
SELECT @debt AS total_debt, @message AS message;

CALL GetPatientDebt(NULL, NULL, @debt, @message);
SELECT @debt AS total_debt, @message AS message;

CALL GetPatientDebt(99, NULL, @debt, @message);
SELECT @debt AS total_debt, @message AS message;