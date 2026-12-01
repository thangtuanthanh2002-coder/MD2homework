USE students;
DESCRIBE students;
ALTER TABLE students
ADD COLUMN class_name VARCHAR(50);
CREATE VIEW v_student_basic AS
SELECT student_id, full_name, class_name
FROM students;