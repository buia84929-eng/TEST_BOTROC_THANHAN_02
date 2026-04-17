CREATE DATABASE TestC;
USE TestC;

CREATE TABLE Sessions(
	session_id INT PRIMARY KEY AUTO_INCREMENT,
    session_title VARCHAR(150),
    session_description VARCHAR(255) NOT NULL,
    session_status INT DEFAULT 1
);

CREATE TABLE Lessons(
	lesson_id INT PRIMARY KEY AUTO_INCREMENT,
    lesson_title VARCHAR(150),
    lesson_content TEXT,
    lesson_status INT,
    session_id INT,
    FOREIGN KEY (session_id) REFERENCES Sessions(session_id)
);

-- Câu 1 : 
ALTER TABLE Lessons
ADD COLUMN duration INT;

-- Câu 2 :
INSERT INTO Sessions (session_title, session_description, session_status)
VALUES  ('Session 1: DDL', 'Data Definition Language', 1),
		('Session 2: DML', 'Data Manipulation Language ', 1);

INSERT INTO Lessons (lesson_title, lesson_content, lesson_status, session_id, duration)
VALUES 
-- Session 1
('Lesson 1: DDL là gì?','DDL (Data Definition Language) là nhóm câu lệnh SQL dùng để định nghĩa và thay đổi cấu trúc của cơ sở dữ liệu như CREATE, ALTER, DROP.', 1, 1, 30),
('Lesson 2: CREATE TABLE','Câu lệnh CREATE TABLE được sử dụng để tạo bảng mới trong cơ sở dữ liệu với các cột và kiểu dữ liệu xác định.', 3, 1, 25),
('Lesson 3: DDL đóng vai trò như một kiến trúc sư','Chỉnh sửa cấu trúc hiện tại: Khi dự án cần thay đổi, lệnh ALTER giúp lập trình viên thêm cột, đổi kiểu dữ liệu, hoặc cấu hình lại bảng hiện có, đảm bảo cơ sở dữ liệu luôn phù hợp với yêu cầu mới.',5, 1, 40),

-- Session 2
('Lesson 1: DML là gì?','DML (Data Manipulation Language) bao gồm các câu lệnh như INSERT, UPDATE, DELETE để thao tác dữ liệu.', 1, 2, 35),
('Lesson 2: INSERT','Câu lệnh INSERT dùng để thêm dữ liệu vào bảng.', 1, 2, 20),
('Lesson 3: UPDATE','Câu lệnh UPDATE dùng để cập nhật dữ liệu đã tồn tại trong bảng.', 2, 2, 30);

-- Câu 3 :
SELECT l.lesson_id, l.lesson_title, l.lesson_content, l.lesson_status
FROM Lessons l;

SELECT l.lesson_id
FROM Lessons l 
WHERE session_id = 1;

SELECT l.lesson_status
FROM Lessons l
WHERE lesson_status = 1;

SELECT lesson_title
FROM Lessons;

--  Câu 4 :
UPDATE Lessons
SET lesson_title = 'Lesson 1: Giới thiệu về DDL'
WHERE lesson_id = 1;

UPDATE Lessons
SET lesson_status = 0
WHERE session_id = 1;

-- Câu 5 :
DELETE FROM Lessons
WHERE lesson_id = 2;

DELETE FROM Sessions
WHERE session_id = 3;