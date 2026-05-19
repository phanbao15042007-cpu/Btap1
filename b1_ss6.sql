CREATE DATABASE b1_ss7;
USE b1_ss7;
CREATE TABLE Instructors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE Courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructors(id)
);

INSERT INTO Instructors (id, full_name) VALUES 
(1, 'Nguyen Van B'),
(2, 'Le Thi C'),
(3, 'Nguyen Minh Anh'),
(4, 'Phan Hoang Bach'),
(5, 'Tran Van A');

INSERT INTO Courses (title, price, instructor_id) VALUES 
('ReactJS Cơ bản', 1500000, 1),
('NodeJS Thực chiến', 2000000, 2),
('Cấu trúc dữ liệu', 1200000, 1),
('Lập trình C++ căn bản', 1200000, 5),
('C++ Nâng cao', 1800000, 3);

INSERT INTO Courses (title, price, instructor_id)
VALUES ('Java Spring Boot', 1800000, 5);

SELECT *
FROM Courses
WHERE price IN (
    SELECT price
    FROM Courses
    WHERE instructor_id = 5
);