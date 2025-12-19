-- University Course Management System
DROP DATABASE IF EXISTS project;
CREATE DATABASE project;
USE project;


-- Students Table

DROP TABLE IF EXISTS Students;
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);


-- Departments Table

DROP TABLE IF EXISTS Departments;
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);


-- Courses Table

DROP TABLE IF EXISTS Courses;
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


-- Instructors Table

DROP TABLE IF EXISTS Instructors;
CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);


-- Enrollments Table

DROP TABLE IF EXISTS Enrollments;
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);


-- Insert Data
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1, 'Aarav', 'Sharma', 'aarav.sharma@example.com', '2002-05-12', '2020-08-15'),
(2, 'Ananya', 'Gupta', 'ananya.gupta@example.com', '2003-09-23', '2021-07-10'),
(3, 'Rohan', 'Mehta', 'rohan.mehta@example.com', '2001-12-05', '2019-06-20'),
(4, 'Isha', 'Patel', 'isha.patel@example.com', '2002-03-18', '2020-08-15'),
(5, 'Karan', 'Singh', 'karan.singh@example.com', '2004-11-30', '2022-01-05'),
(6, 'Priya', 'Verma', 'priya.verma@example.com', '2003-07-14', '2021-09-01'),
(7, 'Vivaan', 'Kumar', 'vivaan.kumar@example.com', '2002-10-22', '2020-08-15'),
(8, 'Sanya', 'Chopra', 'sanya.chopra@example.com', '2004-01-08', '2022-02-10'),
(9, 'Aditya', 'Rao', 'aditya.rao@example.com', '2001-06-16', '2019-08-20'),
(10, 'Meera', 'Shah', 'meera.shah@example.com', '2003-04-25', '2021-07-15');

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(101, 'Computer Science'),
(102, 'Mathematics'),
(103, 'Physics'),
(104, 'English Literature'),
(105, 'Economics'),
(106, 'Chemistry'),
(107, 'Biology'),
(108, 'History'),
(109, 'Psychology'),
(110, 'Philosophy');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(1, 'Introduction to Programming', 101, 4),
(2, 'Data Structures', 101, 3),
(3, 'Database Systems', 101, 3),
(4, 'Operating Systems', 101, 4),
(5, 'Computer Networks', 101, 3),
(6, 'Calculus I', 102, 4),
(7, 'Linear Algebra', 102, 3),
(8, 'Statistics', 102, 3),
(9, 'Physics I', 103, 4),
(10, 'Chemistry I', 103, 4),
(11, 'English Literature', 104, 3),
(12, 'Creative Writing', 104, 3),
(13, 'Economics', 105, 3),
(14, 'Accounting', 105, 3),
(15, 'Marketing Fundamentals', 105, 3);

INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Dr. Rajesh', 'Sharma', 'rajesh.sharma@university.com', 101, 90000),
(2, 'Dr. Anjali', 'Verma', 'anjali.verma@university.com', 101, 85000),
(3, 'Dr. Vikram', 'Kumar', 'vikram.kumar@university.com', 101, 88000),
(4, 'Dr. Neha', 'Patel', 'neha.patel@university.com', 102, 80000),
(5, 'Dr. Rohan', 'Mehta', 'rohan.mehta@university.com', 102, 82000),
(6, 'Dr. Priya', 'Gupta', 'priya.gupta@university.com', 103, 78000),
(7, 'Dr. Karan', 'Singh', 'karan.singh@university.com', 103, 77000),
(8, 'Dr. Sanya', 'Chopra', 'sanya.chopra@university.com', 104, 75000),
(9, 'Dr. Aarav', 'Rao', 'aarav.rao@university.com', 104, 74000),
(10, 'Dr. Meera', 'Shah', 'meera.shah@university.com', 105, 76000),
(11, 'Dr. Vivaan', 'Kumar', 'vivaan.kumar@university.com', 105, 78000);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1, 1, 1, '2020-08-15'),
(2, 1, 2, '2020-08-16'),
(3, 2, 1, '2021-07-10'),
(4, 2, 3, '2021-07-12'),
(5, 3, 4, '2019-06-20'),
(6, 3, 5, '2019-06-22'),
(7, 4, 2, '2020-08-18'),
(8, 4, 3, '2020-08-19'),
(9, 5, 1, '2022-01-05'),
(10, 5, 5, '2022-01-06'),
(11, 6, 3, '2021-09-01'),
(12, 6, 4, '2021-09-03'),
(13, 7, 1, '2020-08-15'),
(14, 7, 2, '2020-08-16'),
(15, 8, 5, '2022-02-10'),
(16, 9, 4, '2019-08-20'),
(17, 10, 2, '2021-07-15');


-- Queries (2–16)

-- 1. Perform CURD operations on all tables.

-- 01. Students Table

INSERT INTO Students (StudentID, Firstname, LastName, Email, BirthDate, EnrollmentDate) VALUES
(11, 'Tarun', 'Joshi', 'tarun.joshi@example.com', '2003-02-14', '2021-08-15');

SELECT * FROM Students;
SELECT * FROM Students WHERE EnrollmentDate > '2020-01-01';

UPDATE Students
SET Email = 'tarun.joshi123@example.com'
WHERE StudentID = 11;

DELETE FROM Students
WHERE StudentID = 11;

-- 02. Courses Table

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(16, 'Artificial Intelligence', 101, 3);

SELECT * FROM Courses;
SELECT * FROM Courses WHERE DepartmentID = 101;

UPDATE Courses
SET Credits = 4
WHERE CourseID = 16;

DELETE FROM Courses
WHERE CourseID = 16;

-- 03. Instructors Table

INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID) VALUES
(12, 'Dr. Simran', 'Malhotra', 'simran.malhotra@university.com', 102);

SELECT * FROM Instructors;
SELECT * FROM Instructors WHERE DepartmentID = 102;

UPDATE Instructors
SET Email = 'simran.malhotra123@university.com'
WHERE InstructorID = 12;

DELETE FROM Instructors
WHERE InstructorID = 12;

-- 04. Departments Table

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(111, 'Political Science');

SELECT * FROM Departments;
SELECT * FROM Departments WHERE DepartmentName = 'Economics';

UPDATE Departments
SET DepartmentName = 'Economics and Finance'
WHERE DepartmentID = 105;

DELETE FROM Departments
WHERE DepartmentID = 111;

-- 05. Enrollments Table

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(18, 2, 4, '2021-07-20');

SELECT * FROM Enrollments;

SELECT e.EnrollmentID, s.FirstName, s.LastName, c.CourseName
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE s.StudentID = 2;

UPDATE Enrollments
SET EnrollmentDate = '2021-08-01'
WHERE EnrollmentID = 17;

DELETE FROM Enrollments
WHERE EnrollmentID = 18;
-- 2
SELECT * FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

-- 3

SELECT * FROM Courses
WHERE DepartmentID = 102
LIMIT 5;

-- 4
SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

-- 5
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
WHERE s.StudentID IN (
    SELECT StudentID FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'Database Systems'
)
AND s.StudentID IN (
    SELECT StudentID FROM Enrollments e
    JOIN Courses c ON e.CourseID = c.CourseID
    WHERE c.CourseName = 'Data Structures'
);

-- 6
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Database Systems', 'Data Structures');

-- 7
SELECT AVG(Credits) AS AvgCredits
FROM Courses;

-- 8
SELECT MAX(Salary) AS MaxSalary
FROM Instructors
WHERE DepartmentID = 101;

-- 9
SELECT d.DepartmentName, COUNT(e.StudentID) AS TotalStudents
FROM Departments d
JOIN Courses c ON d.DepartmentID = c.DepartmentID
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentName;

-- 10
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c ON e.CourseID = c.CourseID;

-- 11
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c ON e.CourseID = c.CourseID;

-- 12
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- 13
SELECT StudentID, FirstName, LastName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- 14
SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- 15
SELECT e.EnrollmentID, e.StudentID, e.CourseID,
       SUM(1) OVER (ORDER BY e.EnrollmentID) AS RunningTotal
FROM Enrollments e;

-- 16
SELECT StudentID, FirstName, LastName,
       CASE 
           WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4 THEN 'Senior'
           ELSE 'Junior'
       END AS Status
FROM Students;
