SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);
-- Lỗi: = chỉ so sánh 1 gtri
-- sửa:
SELECT title, price
FROM Courses
WHERE price in (SELECT price FROM Courses WHERE instructor_id = 5);