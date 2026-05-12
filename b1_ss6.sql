CREATE DATABASE ss06_b1;
USE ss06_b1;

SELECT title, price
FROM Courses
WHERE price = (SELECT price FROM Courses WHERE instructor_id = 5);

-- Bản chất: Toán tử = chỉ có thể so sánh 1-1 (một giá trị với một giá trị duy nhất).
-- Vì sao lỗi: Khi ông A có nhiều khóa học, Subquery trả về một danh sách gồm nhiều mức giá. Bạn không thể dùng dấu = để so sánh một giá trị với một danh sách, hệ thống không hiểu được nên sẽ báo lỗi "Subquery returns more than 1 row" (Truy vấn trả về nhiều hơn 1 dòng).

-- Cách sửa
SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);