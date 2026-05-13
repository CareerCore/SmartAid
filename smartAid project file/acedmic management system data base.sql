-- Create Database
CREATE DATABASE student_management;
USE student_management;

-- =======================
-- STUDENT TABLE
-- =======================
CREATE TABLE student(
    stu_id INT PRIMARY KEY,
    stu_Name VARCHAR(20) NOT NULL,
    Father_Name VARCHAR(20),
    Department VARCHAR(20),
    Age INT CHECK (Age >= 18),
    Phone_No VARCHAR(15) UNIQUE,
    DOB DATE,
    Address VARCHAR(30)
);

INSERT INTO student VALUES
(1001,'Sami','Tariq','IT',20,'3216609596','2003-03-17','Lahore'),
(1002,'Hassan','Fareed','CS',22,'3216609597','2002-03-18','Faisalabad'),
(1003,'Haider','Ali','SE',20,'3216609598','2004-04-15','Sahiwal'),
(1004,'Ali','Haider','IT',25,'3216609599','2000-03-13','Karachi'),
(1005,'Ahmad','Muhammad','MD',22,'3216609696','2002-04-16','Lahore'),
(1006,'Zahid','Rashid','CS',21,'3216609796','2003-03-15','Sargodha'),
(1007,'Sumair','Ali','IT',24,'3216609896','2002-03-17','Multan'),
(1008,'Zoha','Ahmad','SE',23,'3216609996','2001-03-14','Islamabad'),
(1009,'Fizza','Abdullah','SE',24,'3216609096','2000-03-17','Lahore'),
(1010,'Shuja','Qamar','IT',20,'3216609536','2002-07-13','Lahore');

-- =======================
-- FACULTY TABLE
-- =======================
CREATE TABLE faculty(
    Teacher_name VARCHAR(30) NOT NULL,
    T_id INT PRIMARY KEY,
    course VARCHAR(30),
    course_id INT UNIQUE,
    Phone_No VARCHAR(15),
    Department VARCHAR(20)
);

INSERT INTO faculty VALUES
('Sanya Abdullah',4001,'Programming Fundamental',3001,'3127593945','IT'),
('Zeeshan Mubeen',4002,'OOP',3002,'3127595435','CS'),
('Arooj Khan',4003,'Applied Physics',3003,'3124563945','CS'),
('Fiaz Doggar',4004,'Database',3004,'3127123945','SE'),
('Shahid',4005,'Assembly Language',3005,'3127987947','SE');

-- =======================
-- COURSES TABLE
-- =======================
CREATE TABLE courses(
    course_Name VARCHAR(30),
    course_id INT PRIMARY KEY,
    instructor_id INT UNIQUE,
    credit_hour INT,
    FOREIGN KEY (instructor_id) REFERENCES faculty(T_id)
);

INSERT INTO courses VALUES
('Programming Fundamental',3001,4001,4),
('OOP',3002,4002,4),
('Applied Physics',3003,4003,3),
('Database',3004,4004,4),
('Assembly Language',3005,4005,4);

-- =======================
-- ENROLLMENT TABLE
-- =======================
CREATE TABLE Enrollment(
    enroll_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES student(stu_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO Enrollment VALUES
(1111,1001,3001,'2022-10-25'),
(1112,1002,3002,'2022-10-28'),
(1113,1003,3003,'2022-11-26'),
(1114,1004,3004,'2022-10-30'),
(1115,1005,3005,'2022-09-25');

-- =======================
-- QUERIES
-- =======================

-- View Data
SELECT * FROM student;

-- Update
UPDATE student 
SET stu_Name='Muhammad', Department='CS'
WHERE stu_id=1003;

-- Delete
DELETE FROM student WHERE stu_id=1005;

-- Aggregate
SELECT MIN(Age) AS Min_Age FROM student;
SELECT MAX(Age) AS Max_Age FROM student;

-- Sorting
SELECT * FROM student ORDER BY Age ASC;
SELECT * FROM student ORDER BY Age DESC;

-- LIKE Queries
SELECT * FROM student WHERE stu_Name LIKE 'A%';
SELECT * FROM student WHERE stu_Name LIKE '%am%';

-- JOIN
SELECT s.stu_id, s.stu_Name, e.enroll_id, e.enrollment_date
FROM student s
INNER JOIN Enrollment e ON s.stu_id = e.student_id;

SELECT f.Teacher_Name, c.course_Name
FROM faculty f
RIGHT JOIN courses c ON f.T_id = c.instructor_id;