CREATE DATABASE session06;

CREATE SCHEMA btvn05;

set search_path to btvn05;


CREATE TABLE Course
(
    id         SERIAL PRIMARY KEY,
    title      VARCHAR(100),
    instructor VARCHAR(50),
    price      NUMERIC(10, 2),
    duration   INT
);

-- 1. Thêm ít nhất 6 khóa học vào bảng
INSERT INTO Course (title, instructor, price, duration)
VALUES ('SQL từ cơ bản đến nâng cao', 'Nguyễn Văn A', 1500000.00, 40),
       ('Khóa học Java Demo', 'Trần Thị B', 300000.00, 15),
       ('Master SQL Server', 'Lê Văn C', 800000.00, 25),
       ('Python Data Science', 'Phạm Thị D', 2200000.00, 50),
       ('Lập trình Frontend Demo', 'Hoàng Văn E', 0.00, 5),
       ('Làm chủ ReactJS', 'Vũ Thị F', 1200000.00, 35),
       ('Học nhanh PostgreSQL', 'Đặng Văn G', 600000.00, 20);

-- 2. Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE Course
SET price = price * 1.15
WHERE duration > 30;

-- 3. Xóa khóa học có tên chứa từ khóa "Demo"
DELETE
FROM Course
WHERE title LIKE '%Demo%';

-- 4. Hiển thị các khóa học có tên chứa từ "SQL" (không phân biệt hoa thường)
SELECT *
FROM Course
WHERE title ILIKE '%SQL%';

-- 5. Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
SELECT *
FROM Course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;