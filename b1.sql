-- Phần A: Phân tích
-- Câu lệnh tái hiện lỗi:

CALL CancelAppointment(101);

-- Procedure hiện tại không kiểm tra trạng thái trước khi cập nhật. Vì vậy mọi lịch hẹn (kể cả Completed) đều bị update sang Cancelled, vi phạm rule nghiệp vụ.-

-- Phần B sửa mã 

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE current_status VARCHAR(20);

    -- Lấy trạng thái hiện tại
    SELECT status INTO current_status
    FROM Appointments
    WHERE appointment_id = p_appointment_id;

    -- Kiểm tra chỉ cho phép hủy khi là 'Pending'
    IF current_status = 'Pending' THEN
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Chỉ được hủy lịch ở trạng thái Pending';
    END IF;

END //

DELIMITER ;