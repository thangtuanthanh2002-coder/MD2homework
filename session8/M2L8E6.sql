USE students;

DROP PROCEDURE IF EXISTS sp_classify_student;

DELIMITER //

CREATE PROCEDURE sp_classify_student(
    IN p_average_score DECIMAL(4,2),
    OUT p_academic_rating VARCHAR(50)
)
BEGIN
    -- Khai báo biến trung gian
    DECLARE v_rating VARCHAR(50);

    -- Phân loại học lực bằng CASE
    SET v_rating = CASE
        WHEN p_average_score >= 8.0 THEN 'Giỏi'
        WHEN p_average_score >= 6.5 THEN 'Khá'
        WHEN p_average_score >= 5.0 THEN 'Trung bình'
        ELSE 'Yếu'
    END;

    -- Gán kết quả vào tham số OUT
    SET p_academic_rating = v_rating;

END //

DELIMITER ;

SET @rating = '';

CALL sp_classify_student(8.5, @rating);

SELECT @rating AS academic_rating;
