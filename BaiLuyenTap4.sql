CREATE DATABASE IF NOT EXISTS EduPro_Management;
USE EduPro_Management;

CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(15, 2) NOT NULL
);

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT NULL,
    credits INT NOT NULL,
    tuition_fee DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE SET NULL
);

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender ENUM('Nam', 'Nữ', 'Khác')
);

CREATE TABLE enrollments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    score FLOAT NULL,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
);

INSERT INTO teachers (full_name, salary) VALUES 
('Nguyễn Văn An', 15000000),
('Trần Thị Bình', 18000000),
('Lê Văn Cường', 12000000);

INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) VALUES 
('Lập trình Java IT', 1, 3, 3000000),
('Cấu trúc dữ liệu IT', 1, 4, 4000000),
('Cơ sở dữ liệu', 2, 3, 2500000),
('Marketing căn bản', 3, 2, 2000000),
('Kỹ năng mềm', 3, 2, 1500000),
('Trí tuệ nhân tạo IT', NULL, 4, 5000000);

INSERT INTO students (full_name, date_of_birth, gender) VALUES 
('Phạm Minh Hoàng', '2004-05-12', 'Nam'),
('Nguyễn Thùy Chi', '2004-08-20', 'Nữ'),
('Trần Bảo Nam', '2003-01-15', 'Nam'),
('Lê Mỹ Linh', '2005-11-30', 'Nữ'),
('Vũ Quốc Anh', '2004-03-10', 'Nam'),
('Đỗ Thanh Hằng', '2004-07-22', 'Nữ'),
('Hoàng Văn Thái', '2003-09-05', 'Nam'),
('Bùi Tuyết Mai', '2005-02-14', 'Nữ'),
('Phan Đăng Khôi', '2004-12-01', 'Nam'),
('Ngô Phương Anh', '2004-06-18', 'Nữ');

INSERT INTO enrollments (student_id, course_id, enroll_date, score) VALUES 
(1, 1, '2026-01-10', 8.5), (2, 1, '2026-01-10', 7.0),
(3, 2, '2026-01-11', 9.0), (4, 2, '2026-01-11', 6.5),
(5, 3, '2026-01-12', 8.0), (6, 3, '2026-01-12', 7.5),
(7, 4, '2026-01-13', 9.5), (8, 4, '2026-01-13', 5.0),
(9, 5, '2026-01-14', 8.0), (10, 5, '2026-01-14', 8.5),
(1, 2, '2026-01-15', 7.5), (2, 3, '2026-01-15', 6.0),
(3, 1, '2026-01-16', 8.0),
(4, 6, '2026-01-17', NULL),
(5, 6, '2026-01-17', NULL);

UPDATE teachers 
SET salary = salary * 1.10
WHERE id IN (
    SELECT DISTINCT teacher_id 
    FROM courses 
    WHERE course_name LIKE '%IT%' 
    AND teacher_id IS NOT NULL
);

SELECT * FROM teachers;