CREATE DATABASE student_analysis;
USE student_analysis;
CREATE TABLE studentsdetail (
    student_id INT,
    name VARCHAR(50),
    subject VARCHAR(50),
    marks INT
);
INSERT INTO studentsdetail VALUES
(1, 'Arun', 'Maths', 85),
(1, 'Arun', 'Science', 78),
(2, 'Priya', 'Maths', 92),
(2, 'Priya', 'Science', 88),
(3, 'Kumar', 'Maths', 45),
(3, 'Kumar', 'Science', 50),
(4, 'Sneha', 'Maths', 75),
(4, 'Sneha', 'Science', 82),
(4, 'Sneha', 'English', 68),
(5, 'Rahul', 'Maths', 90),
(5, 'Rahul', 'Science', 88),
(5, 'Rahul', 'English', 92),
(6, 'Divya', 'Maths', 55),
(6, 'Divya', 'Science', 60),
(6, 'Divya', 'English', 58);

