USE RikkeiClinicDB;

-- Phần A
UPDATE Appointments 
SET status = 'Completed' 
WHERE appointment_id = 104;

-- Phần B
DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Tuyệt đối không được phép thay đổi trạng thái của những lịch khám đã Completed';
    END IF;
END //

DELIMITER ;
