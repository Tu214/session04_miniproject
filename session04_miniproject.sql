CREATE DATABASE session04_miniproject;
USE session04_miniproject;

CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_fullname VARCHAR(100) NOT NULL,
    student_dob DATE NOT NULL,
    student_email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    instructor_fullname VARCHAR(100) NOT NULL,
    instructor_email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    description TEXT,
    total_sessions INT CHECK (total_sessions > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    enrollment_date DATE NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score >= 0 AND midterm_score <= 10),
    final_score DECIMAL(4,2) CHECK (final_score >= 0 AND final_score <= 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student(student_fullname, student_dob, student_email)
VALUES	('Nguyễn Văn An', '2002-05-15', 'an.nguyen@email.com'),
		('Trần Thị Bình', '2003-08-22', 'binh.tran@email.com'),
		('Lê Hoàng Cường', '2001-12-10', 'cuong.le@email.com'),
		('Phạm Thu Dung', '2002-03-05', 'dung.pham@email.com'),
		('Hoàng Trọng Ân', '2003-11-20', 'an.hoang@email.com');

INSERT INTO Instructor(instructor_fullname, instructor_email)
VALUES 	('Tiến sĩ Lê Khắc', 'khac.le@university.edu'),
		('Thạc sĩ Mai Phương', 'phuong.mai@university.edu'),
		('Tiến sĩ Trần Vũ', 'vu.tran@university.edu'),
		('Giáo sư Đặng Sơn', 'son.dang@university.edu'),
		('Thạc sĩ Vũ Lan', 'lan.vu@university.edu');
        
INSERT INTO Course(course_name, des, total_sessions, instructor_id)
VALUES 	('Cơ sở dữ liệu', 'Học về SQL, thiết kế ERD', 30, 1),
		('Lập trình Python', 'Lập trình cơ bản với Python', 20, 2),
		('Trí tuệ nhân tạo', 'Nhập môn AI và Machine Learning', 45, 3),
		('Cấu trúc dữ liệu', 'CTDL và thuật toán cơ bản', 35, 4),
		('Phát triển Web', 'HTML, CSS, JS và React', 40, 5);
        
INSERT INTO Enrollment(student_id, course_id, enrollment_date)
VALUES 	(1, 1, '2023-09-01'),
		(1, 2, '2023-09-02'),
		(2, 1, '2023-09-01'),
		(3, 3, '2023-09-05'),
		(4, 5, '2023-09-06'),
		(5, 4, '2023-09-07'),
		(5, 5, '2023-09-08');
        
INSERT INTO Result (student_id, course_id, midterm_score, final_score) 
VALUES 	(1, 1, 8.5, 9.0),
		(1, 2, 7.0, 8.5),
		(2, 1, 9.0, 9.5),
		(3, 3, 6.5, 7.0),
		(4, 5, 8.0, 8.0),
		(5, 4, 5.5, 6.0),
		(5, 5, 7.5, 8.5);

UPDATE Student 
SET student_email = 'an.nguyen.new@email.com' 
WHERE student_id = 1;


UPDATE Course 
SET des = 'Lập trình cơ bản và nâng cao với Python' 
WHERE course_id = 2;

UPDATE Result 
SET final_score = 8.0 
WHERE student_id = 3 AND course_id = 3;

DELETE FROM Result 
WHERE student_id = 5 AND course_id = 4;

DELETE FROM Enrollment 
WHERE student_id = 5 AND course_id = 4;

-- 1. Lấy danh sách tất cả sinh viên
SELECT * FROM Student;

-- 2. Lấy danh sách giảng viên
SELECT * FROM Instructor;

-- 3. Lấy danh sách các khóa học
SELECT * FROM Course;

-- 4. Lấy thông tin các lượt đăng ký khóa học
SELECT * FROM Enrollment;

-- 5. Lấy thông tin các lần đánh giá kết quả (Score)
SELECT * FROM Result;