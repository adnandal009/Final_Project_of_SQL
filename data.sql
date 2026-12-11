CREATE DATABASE Final_Project;
USE Final_Project;
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(35) NOT NULL,
    LastName VARCHAR(35) NOT NULL,
    Email VARCHAR(50) NOT NULL,
    BirthDate Date NOT NULL,
    EnrollmentDate Date NOT NULL
);
INSERT INTO Students (FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
('Rahul', 'Sharma', 'rahul.sharma@gmail.com', '2003-05-14', '2023-07-10'),
('Priya', 'Patel', 'priya.patel@gmail.com', '2004-02-21', '2023-07-12'),
('Amit', 'Verma', 'amit.verma@gmail.com', '2002-11-08', '2022-08-15'),
('Neha', 'Joshi', 'neha.joshi@gmail.com', '2003-09-17', '2023-07-10'),
('Karan', 'Mehta', 'karan.mehta@gmail.com', '2004-04-25', '2024-01-05'),
('Sneha', 'Desai', 'sneha.desai@gmail.com', '2003-12-03', '2023-07-15'),
('Vikas', 'Yadav', 'vikas.yadav@gmail.com', '2002-06-19', '2022-08-20'),
('Anjali', 'Shah', 'anjali.shah@gmail.com', '2004-08-11', '2024-01-10'),
('Rohit', 'Kumar', 'rohit.kumar@gmail.com', '2003-03-29', '2023-07-18'),
('Pooja', 'Singh', 'pooja.singh@gmail.com', '2002-10-05', '2022-08-12'),
('Arjun', 'Reddy', 'arjun.reddy@gmail.com', '2004-01-16', '2024-01-08'),
('Kavita', 'Mishra', 'kavita.mishra@gmail.com', '2003-07-22', '2023-07-20'),
('Sahil', 'Gupta', 'sahil.gupta@gmail.com', '2002-12-14', '2022-08-18'),
('Riya', 'Chauhan', 'riya.chauhan@gmail.com', '2004-06-09', '2024-01-12'),
('Nikhil', 'Panchal', 'nikhil.panchal@gmail.com', '2003-04-02', '2023-07-22'),
('Meera', 'Trivedi', 'meera.trivedi@gmail.com', '2002-09-13', '2022-08-25'),
('Harsh', 'Patel', 'harsh.patel@gmail.com', '2004-03-18', '2024-01-15'),
('Simran', 'Kaur', 'simran.kaur@gmail.com', '2003-11-27', '2023-07-25'),
('Dev', 'Malhotra', 'dev.malhotra@gmail.com', '2002-07-07', '2022-08-28'),
('Isha', 'Thakur', 'isha.thakur@gmail.com', '2004-05-30', '2024-01-18');

CREATE TABLE Departments(
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY ,
    DepartmentName VARCHAR(35) NOT NULL
);
INSERT INTO Departments
(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Electronics'),
(4, 'Mathematics'),
(5, 'Data Science');

CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(35) NOT NULL,
    DepartmentID INT ,
    Credits INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Courses
(CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Database Management', 1, 4),
(102, 'Web Development', 2, 3),
(103, 'Python Programming', 1, 4),
(104, 'Java Programming', 1, 4),
(105, 'Computer Networks', 2, 3),
(106, 'Operating Systems', 1, 4),
(107, 'Data Structures', 1, 4),
(108, 'Software Engineering', 2, 3),
(109, 'Artificial Intelligence', 5, 4),
(110, 'Machine Learning', 5, 4),
(111, 'Cyber Security', 2, 3),
(112, 'Cloud Computing', 2, 3),
(113, 'Computer Graphics', 1, 4),
(114, 'Mobile App Development', 2, 3),
(115, 'Data Science', 5, 4),
(116, 'Digital Electronics', 3, 3),
(117, 'Mathematics', 4, 4),
(118, 'Statistics', 4, 3),
(119, 'Information Technology', 2, 3),
(120, 'Internet of Things', 3, 4);




CREATE TABLE Instructors (
    InstructorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(35) NOT NULL,
    LastName VARCHAR(35) NOT NULL,
    Email VARCHAR(55) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors
(InstructorID, FirstName, LastName, Email, DepartmentID) VALUES
(1, 'Aarav', 'Sharma', 'aarav.sharma@gmail.com', 1),
(2, 'Priya', 'Patel', 'priya.patel@gmail.com', 2),
(3, 'Rahul', 'Verma', 'rahul.verma@gmail.com', 1),
(4, 'Neha', 'Joshi', 'neha.joshi@gmail.com', 4),
(5, 'Karan', 'Mehta', 'karan.mehta@gmail.com', 3),
(6, 'Sneha', 'Desai', 'sneha.desai@gmail.com', 1),
(7, 'Vikas', 'Yadav', 'vikas.yadav@gmail.com', 1),
(8, 'Anjali', 'Shah', 'anjali.shah@gmail.com', 2),
(9, 'Rohit', 'Kumar', 'rohit.kumar@gmail.com', 5),
(10, 'Pooja', 'Singh', 'pooja.singh@gmail.com', 5),
(11, 'Arjun', 'Reddy', 'arjun.reddy@gmail.com', 2),
(12, 'Kavita', 'Mishra', 'kavita.mishra@gmail.com', 2),
(13, 'Sahil', 'Gupta', 'sahil.gupta@gmail.com', 1),
(14, 'Riya', 'Chauhan', 'riya.chauhan@gmail.com', 2),
(15, 'Nikhil', 'Panchal', 'nikhil.panchal@gmail.com', 5),
(16, 'Meera', 'Trivedi', 'meera.trivedi@gmail.com', 3),
(17, 'Harsh', 'Malhotra', 'harsh.malhotra@gmail.com', 4),
(18, 'Simran', 'Kaur', 'simran.kaur@gmail.com', 4),
(19, 'Dev', 'Thakur', 'dev.thakur@gmail.com', 2),
(20, 'Isha', 'Patel', 'isha.patel@gmail.com', 3);

CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate Date,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES
(1, 101, '2023-07-10'),
(2, 102, '2023-07-12'),
(3, 103, '2022-08-15'),
(4, 104, '2023-07-10'),
(5, 105, '2024-01-05'),
(6, 106, '2023-07-15'),
(7, 107, '2022-08-20'),
(8, 108, '2024-01-10'),
(9, 109, '2023-07-18'),
(10, 110, '2022-08-12'),
(11, 111, '2024-01-08'),
(12, 112, '2023-07-20'),
(13, 113, '2022-08-18'),
(14, 114, '2024-01-12'),
(15, 115, '2023-07-22'),
(16, 116, '2022-08-25'),
(17, 117, '2024-01-15'),
(18, 118, '2023-07-25'),
(19, 119, '2022-08-28'),
(20, 120, '2024-01-18'),
(1, 103, '2023-07-15'),
(2, 104, '2023-07-16'),
(3, 107, '2022-08-20'),
(4, 106, '2023-07-18'),
(5, 109, '2024-01-10'),
(6, 110, '2023-07-20'),
(7, 113, '2022-08-25'),
(8, 115, '2024-01-15'),
(9, 101, '2023-07-22'),
(10, 102, '2022-08-18'),
(11, 105, '2024-01-12'),
(12, 108, '2023-07-25'),
(13, 111, '2022-08-22'),
(14, 112, '2024-01-20'),
(15, 114, '2023-07-28'),
(16, 117, '2022-08-30'),
(17, 118, '2024-01-22'),
(18, 119, '2023-07-30'),
(19, 120, '2022-09-01'),
(20, 116, '2024-01-25');

SELECT * FROM Students WHERE YEAR(EnrollmentDate) > 2022;

SELECT * FROM courses WHERE DepartmentID=4 LIMIT 5;

SELECT
e.EnrollmentID,
s.FirstName,
s.LastName,
c.CourseName,
e.EnrollmentDate
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseID=101;

SELECT CourseID,COUNT(StudentID) AS Total_Students FROM Enrollments GROUP by CourseID HAVING COUNT(StudentID)>5;


SELECT * FROM courses WHERE DepartmentID=4 LIMIT 5;
SELECT
e.EnrollmentID,
s.FirstName,
s.LastName,
c.CourseName,
e.EnrollmentDate
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseID=101 AND 107;

SELECT * FROM courses WHERE DepartmentID=4 LIMIT 5;
SELECT
e.EnrollmentID,
s.FirstName,
s.LastName,
c.CourseName,
e.EnrollmentDate
FROM Enrollments e
JOIN Students s ON e.StudentID = s.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
WHERE c.CourseID=101 OR 107;

SELECT AVG(Credits) AS Average_of_All_Courses FROM Courses;


SELECT
    DepartmentID,DepartmentName,
    (SELECT COUNT(StudentID)
     FROM Enrollments e
     JOIN Courses c ON e.CourseID = c.CourseID
     WHERE c.DepartmentID = d.DepartmentID
    ) AS Number_of_Students
FROM Departments d;

SELECT 
    s.StudentID, 
    s.FirstName, 
    s.LastName,
    c.CourseName
FROM Students s
JOIN Enrollments e ON s.StudentID=e.StudentID
JOIN Course c ON c.CourseID=e.CourseID;


SELECT
    DISTINCT
    s.StudentID, 
    s.FirstName, 
    s.LastName,
    c.CourseName
FROM Students s
LEFT JOIN  Enrollments e ON s.StudentID=e.StudentID
LEFT JOIN  Courses c ON c.CourseID=e.CourseID;

SELECT DISTINCT s.StudentID, s.FirstName, s.LastName, s.Email 
FROM Students s 
JOIN Enrollments e ON s.StudentID = e.StudentID 
WHERE e.CourseID IN (
    SELECT CourseID 
    FROM Enrollments 
    GROUP BY CourseID 
    HAVING COUNT(DISTINCT StudentID) > 10
);

SELECT YEAR(EnrollmentDate) AS Extracted_Year FROM Students;

SELECT CONCAT(FirstName,' ',LastName) AS Full_Name FROM  Instructors;

SELECT EnrollmentDate,COUNT(StudentID) as Daily_Count,SUM(COUNT(StudentID)) OVER(ORDER BY EnrollmentDate) AS Running_Total FROM Enrollments GROUP BY EnrollmentDate;

SELECT *,
CASE 
WHEN YEAR(CURDATE()) - YEAR(EnrollmentDate) >=4 THEN 'SENIOR'
ELSE 'JUNIOR'
END AS Status_of_students
 FROM Students;


