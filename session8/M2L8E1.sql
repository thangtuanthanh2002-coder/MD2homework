USE students;
DELIMITER //

CREATE PROCEDURE sp_get_all_students()
BEGIN
    SELECT *
    FROM students;
END //

DELIMITER ;