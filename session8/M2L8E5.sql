USE students;

DROP PROCEDURE IF EXISTS sp_check_employee_income;

DELIMITER //

CREATE PROCEDURE sp_check_employee_income(
    IN p_employee_name VARCHAR(100),
    IN p_salary DECIMAL(15,2)
)
BEGIN
    DECLARE v_income_level VARCHAR(50);

    IF p_salary >= 15000000 THEN
        SET v_income_level = 'Thu nhập cao';

    ELSEIF p_salary >= 8000000 THEN
        SET v_income_level = 'Thu nhập trung bình';

    ELSE
        SET v_income_level = 'Thu nhập thấp';

    END IF;

    SELECT
        p_employee_name AS employee_name,
        v_income_level AS income_level;

END //

DELIMITER ;

CALL sp_check_employee_income('Nguyen Van A', 16000000);

CALL sp_check_employee_income('Nguyen Van B', 10000000);

CALL sp_check_employee_income('Nguyen Van C', 6000000);