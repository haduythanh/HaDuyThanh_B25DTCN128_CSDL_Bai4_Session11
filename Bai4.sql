DELIMITER //
CREATE PROCEDURE GetPatientDebt (
    IN p_ID INT,
    IN p_Phone VARCHAR(20),
    OUT p_TotalDebt DECIMAL(15, 2),
    OUT p_Status VARCHAR(100)
)
BEGIN
    SET p_TotalDebt = 0;
    IF p_ID IS NULL AND (p_Phone IS NULL OR p_Phone = '') THEN
        SET p_Status = 'Nhập ID hoặc Số điện thoại để tra cứu';
    ELSE
        IF p_ID IS NOT NULL THEN
            SELECT Debt INTO p_TotalDebt FROM Patients 
            WHERE ID = p_ID;
        ELSE
            SELECT Debt INTO p_TotalDebt FROM Patients 
            WHERE Phone = p_Phone;
        END IF;
        IF p_TotalDebt IS NULL THEN
            SET p_TotalDebt = 0;
            SET p_Status = 'Không tìm thấy bệnh nhân trong hệ thống';
        ELSE
            SET p_Status = 'Tra cứu thành công';
        END IF;
    END IF;
END 
// DELIMITER ;

SET @debt = 0;
SET @stt = '';

CALL GetPatientDebt(101, NULL, @debt, @stt);
SELECT @debt AS Debt, @stt AS Status;

CALL GetPatientDebt(NULL, '0901234567', @debt, @stt);
SELECT @debt AS Debt, @stt AS Status;

CALL GetPatientDebt(NULL, NULL, @debt, @stt);
SELECT @debt AS Debt, @stt AS Status;

CALL GetPatientDebt(999999, NULL, @debt, @stt);
SELECT @debt AS Debt, @stt AS Status;