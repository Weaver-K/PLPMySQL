CREATE DATABASE SchoolDB;
USE SchoolDB;

-- Classes Table
CREATE TABLE Classes (
	class_id INT PRIMARY KEY AUTO_INCREMENT,
	class_name VARCHAR(100)
);

--     Streams Table
CREATE TABLE Streams (
	stream_id INT PRIMARY KEY
AUTO_INCREMENT,
	class_id INT,
	stream_name VARCHAR(100),
    FOREIGN KEY (class_id) REFERENCES Classes(class_id)
);

-- Students Table 
CREATE TABLE students (
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    surname VARCHAR(100),
	first_name VARCHAR(100),
	last_name VARCHAR(100),
	gender ENUM('Male', 'Female') NOT NULL,
	stream_id INT,
	FOREIGN KEY (stream_id) REFERENCES Streams(stream_id)
) AUTO_INCREMENT = 1;

-- Subjects Table
CREATE TABLE Subjects (
	subject_id INT PRIMARY KEY AUTO_INCREMENT,
	subject_name VARCHAR(100)
);

-- Marks Table
CREATE TABLE Marks (
	mark_id INT PRIMARY KEY AUTO_INCREMENT,
	student_id INT,
	subject_id INT,
	scores DECIMAL(5,2),
	FOREIGN KEY (student_id) REFERENCES students(student_id),
	FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

INSERT INTO Classes (class_name) VALUES 
('Form 1'), 
('Form 2'), 
('Form 3'),
('Form 4');

INSERT INTO Streams (class_id, stream_name) VALUES
(1, 'North'),
(1, 'South'),
(1, 'East'),
(2, 'North'),
(2, 'South'),
(2, 'East'),
(3, 'North'),
(3, 'South'),
(3, 'East'),
(4, 'North'),
(4, 'South'),
(4, 'East');


INSERT INTO students (surname, first_name, last_name,gender, stream_id) VALUES
('Doe', 'John', 'Smith','Male', 1),
('Doe', 'Jane', 'Smith','Female', 2),
('Brown', 'Charlie', 'Johnson', 'Male', 3),
('Black', 'Emily', 'Davis', 'Female', 4),
('White', 'Michael', 'Wilson', 'Male', 1),
('Green', 'Sarah', 'Moore', 'Male', 2),
('Blue', 'David', 'Taylor', 'Male', 3),
('Red', 'Laura', 'Anderson', 'Female', 4),
('Gray', 'James', 'Thomas', 'Male', 1),
('Yellow', 'Linda', 'Jackson', 'Male', 2),
('Crane', 'Kyle', 'Walker', 'Male', 3),
('Stone', 'Nina', 'Harris', 'Female', 4),
('Fox', 'Ethan', 'Martin', 	'Male', 1),
('Wolf', 'Olivia', 'Thompson', 'Female', 2),
('Bear', 'Liam', 'Garcia', 'Female', 3),
('Lion', 'Sophia', 'Mart', 	'Female', 4);


INSERT INTO Subjects (subject_name) VALUES 
('Mathematics'), 
('English'), 
('Science'),
('History');

INSERT INTO Marks (student_id, subject_id, scores) VALUES
(1, 1, 85.5),
(1, 2, 78.0),
(1, 3, 92.0),
(2, 1, 88.0),
(2, 2, 74.5),
(2, 3, 81.0),
(3, 1, 90.0),
(3, 2, 82.5),
(3, 3, 87.0),
(4, 1, 76.5),
(4, 2, 80.0),
(4, 3, 79.5),
(5, 1, 89.0),
(5, 2, 91.5),
(5, 3, 84.0),
(6, 1, 77.0),
(6, 2, 73.5),
(6, 3, 80.0),
(7, 1, 92.0),
(7, 2, 88.5),
(7, 3, 85.0),
(8, 1, 81.0),
(8, 2, 79.5),
(8, 3, 82.0),
(9, 1, 84.0),
(9, 2, 86.5),
(9, 3, 88.0),
(10, 1, 75.0),
(10, 2, 78.5),
(10, 3, 80.0),
(11, 1, 91.0),
(11, 2, 89.5),
(11, 3, 87.0),
(12, 1, 83.0),
(12, 2, 81.5),
(12, 3, 79.0),
(13, 1, 88.0),
(13, 2, 90.5),
(13, 3, 85.0),
(14, 1, 77.0),
(14, 2, 74.5),
(14, 3, 80.0),
(15, 1, 92.0),
(15, 2, 91.5),
(15, 3, 89.0),
(16, 1, 79.0),
(16, 2, 78.5),
(16, 3, 77.0);

