# Final Project – MySQL Database Project

## 📌 Project Overview

**Final Project** is a MySQL-based database management project simulating a college system — students, departments, courses, instructors, and enrollments.

It demonstrates table creation, relationships via foreign keys, data insertion, filtering, joins, subqueries, aggregation, and window functions.

## 🛠️ Technologies Used

- **Database:** MySQL (8.0+)
- **Language:** SQL
- **Concepts:** DDL, DML, DQL, Joins, Subqueries, Aggregate Functions, `GROUP BY`/`HAVING`, `CASE`, Window Functions

## 📂 Database Name

```sql
CREATE DATABASE Final_Project;
USE Final_Project;
```

## 🗄️ Database Tables

| Table Name | Description |
|---|---|
| Students | Stores student personal and enrollment info |
| Departments | Stores department names |
| Courses | Stores course details, linked to a department |
| Instructors | Stores instructor info, linked to a department |
| Enrollments | Links students to the courses they take |

## 📋 Table Structures

### 1. Students

| Column | Data Type | Description |
|---|---|---|
| StudentID | INT | Primary Key, Auto Increment |
| FirstName | VARCHAR(35) | Student First Name |
| LastName | VARCHAR(35) | Student Last Name |
| Email | VARCHAR(50) | Student Email |
| BirthDate | DATE | Date of Birth |
| EnrollmentDate | DATE | Date Joined |

**Operations performed:**
- Insert 20 student records
- Filter students by enrollment year
- Classify students as SENIOR/JUNIOR using CASE

### 2. Departments

| Column | Data Type | Description |
|---|---|---|
| DepartmentID | INT | Primary Key, Auto Increment |
| DepartmentName | VARCHAR(35) | Department Name |

**Operations performed:**
- Insert 5 department records
- Count students per department (correlated subquery)

### 3. Courses

| Column | Data Type | Description |
|---|---|---|
| CourseID | INT | Primary Key, Auto Increment |
| CourseName | VARCHAR(35) | Course Name |
| DepartmentID | INT | Foreign Key referencing Departments |
| Credits | INT | Course Credit Value |

**Operations performed:**
- Insert 20 course records
- Filter courses by department
- Calculate average credits using AVG()

### 4. Instructors

| Column | Data Type | Description |
|---|---|---|
| InstructorID | INT | Primary Key, Auto Increment |
| FirstName | VARCHAR(35) | Instructor First Name |
| LastName | VARCHAR(35) | Instructor Last Name |
| Email | VARCHAR(55) | Instructor Email |
| DepartmentID | INT | Foreign Key referencing Departments |

**Operations performed:**
- Insert 20 instructor records
- Concatenate full names using CONCAT()

### 5. Enrollments

| Column | Data Type | Description |
|---|---|---|
| EnrollmentID | INT | Primary Key, Auto Increment |
| StudentID | INT | Foreign Key referencing Students |
| CourseID | INT | Foreign Key referencing Courses |
| EnrollmentDate | DATE | Date of Enrollment |

**Operations performed:**
- Insert 40 enrollment records
- Join with Students and Courses to view enrollment details
- Find courses with more than 5 / more than 10 enrolled students
- Calculate daily enrollment count and running total using window function

## 📊 SQL Concepts Practiced

### 1. DDL (Data Definition Language)
- CREATE DATABASE
- CREATE TABLE

### 2. DML (Data Manipulation Language)
- INSERT

### 3. DQL (Data Query Language)
- SELECT
- WHERE
- JOIN / LEFT JOIN
- Subqueries (correlated and `IN`)
- GROUP BY
- HAVING
- ORDER BY
- LIMIT

### 4. Aggregate Functions

| Function | Purpose |
|---|---|
| AVG() | Calculates average credits |
| COUNT() | Counts enrolled students per course |
| SUM() | Running total of daily enrollments |

### 5. Other Concepts
- CASE expressions (SENIOR/JUNIOR classification)
- Window functions (`SUM() OVER (ORDER BY ...)`)
- CONCAT() for full names
- YEAR() for date extraction

### 6. Constraints
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- AUTO_INCREMENT

## 📁 Project Structure

```text
│
├── main.sql
├── output.txt
└── README.md
```

## 🔍 Important SQL Queries

**Students enrolled after 2022:**

```sql
SELECT * FROM Students WHERE YEAR(EnrollmentDate) > 2022;
```

**Courses with more than 5 enrolled students:**

```sql
SELECT CourseID, COUNT(StudentID) AS Total_Students
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;
```

**Average credits across all courses:**

```sql
SELECT AVG(Credits) AS Average_of_All_Courses FROM Courses;
```

**Student count per department:**

```sql
SELECT
    DepartmentID, DepartmentName,
    (SELECT COUNT(StudentID)
     FROM Enrollments e
     JOIN Courses c ON e.CourseID = c.CourseID
     WHERE c.DepartmentID = d.DepartmentID
    ) AS Number_of_Students
FROM Departments d;
```

**Daily enrollment count with running total:**

```sql
SELECT EnrollmentDate, COUNT(StudentID) AS Daily_Count,
       SUM(COUNT(StudentID)) OVER (ORDER BY EnrollmentDate) AS Running_Total
FROM Enrollments
GROUP BY EnrollmentDate;
```

**Student seniority classification:**

```sql
SELECT *,
CASE
    WHEN YEAR(CURDATE()) - YEAR(EnrollmentDate) >= 4 THEN 'SENIOR'
    ELSE 'JUNIOR'
END AS Status_of_students
FROM Students;
```


## ▶️ How to Run the Project

1. Install MySQL Server (8.0+ required for window functions).
2. Open MySQL Command Line Client or MySQL Workbench.
3. Run the full script:
   ```sql
   SOURCE final_project.sql;
   ```
4. Execute the SELECT queries to view results.

## Author

```Adnan```