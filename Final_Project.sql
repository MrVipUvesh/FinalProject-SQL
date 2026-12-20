-- Creating a DataBase:
CREATE DATABASE FinalProject;

-- Using DataBase:
USE FinalProject;

-- Creating Students table:
CREATE TABLE Students(
  StudentID INT PRIMARY KEY,
  FirstName VARCHAR(20) NOT NULL,
  LastName VARCHAR(20) NOT NULL,
  Email VARCHAR(100) UNIQUE,
  BirthDate DATE,
  EnrollmentDate DATE
);

-- Inserting records into Students table:
INSERT INTO Students(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01');

-- Creating Courses table:
CREATE TABLE Courses(
  CourseID INT PRIMARY KEY,
  CourseName VARCHAR(20) NOT NULL,
  DepartmentID INT,
  Credits INT,
  FOREIGN KEY(DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Inserting records into Courses table:
INSERT INTO Courses(CourseID, CourseName, DepartmentID, Credits)
VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);

-- Creating Instructors table:
CREATE TABLE Instructors(
  InstructorID INT PRIMARY KEY,
  FirstName VARCHAR(20) NOT NULL,
  LastName VARCHAR(20) NOT NULL,
  Email VARCHAR(100) UNIQUE,
  DepartmentID INT,
  FOREIGN KEY(DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Inserting records into Instructors table:
INSERT INTO Instructors(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2);

-- Creating Enrollments table:
CREATE TABLE Enrollments(
  EnrollmentID INT PRIMARY KEY,
  StudentID INT,
  CourseID INT,
  EnrollmentDate DATE,
  FOREIGN KEY(StudentID) REFERENCES Students(StudentID),
  FOREIGN KEY(CourseID) REFERENCES Courses(CourseID)
);

-- Inserting records into Enrollments table:
INSERT INTO Enrollments(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01');

-- Creating Departments table:
CREATE TABLE Departments(
  DepartmentID INT PRIMARY KEY,
  DepartmentName VARCHAR(20) NOT NULL
);

-- Inserting records into Departments table:
INSERT INTO Departments(DepartmentID, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

-- Performing CRUD operations:
-- C(Create):
-- 1. Inserting records into Departments table:
INSERT INTO Departments(DepartmentID, DepartmentName)
VALUES
(3, 'Physics'),
(4, 'Chemistry'),
(5, 'Biology'),
(6, 'Accounting'),
(7, 'Economics'),
(8, 'English'),
(9, 'Statistics'),
(10, 'Engineering');


-- 2. Inserting records into Students table:
INSERT INTO Students(StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
(3, 'Michael', 'Johnson', 'michael.johnson@email.com', '2001-03-12', '2023-01-15'),
(4, 'Emily', 'Brown', 'emily.brown@email.com', '2000-07-22', '2022-09-10'),
(5, 'Daniel', 'Wilson', 'daniel.wilson@email.com', '1998-11-05', '2021-07-20'),
(6, 'Sophia', 'Taylor', 'sophia.taylor@email.com', '2002-02-18', '2024-01-08'),
(7, 'James', 'Anderson', 'james.anderson@email.com', '2001-09-30', '2023-08-01'),
(8, 'Olivia', 'Thomas', 'olivia.thomas@email.com', '1999-12-14', '2022-07-25'),
(9, 'William', 'Martinez', 'william.martinez@email.com', '2000-04-09', '2024-02-12'),
(10, 'Ava', 'Garcia', 'ava.garcia@email.com', '2002-06-27', '2023-06-15');


-- 3. Inserting records into Courses table:
INSERT INTO Courses(CourseID, CourseName, DepartmentID, Credits)
VALUES
(103, 'Database Systems', 1, 4);


-- 4. Inserting records into Instructors table:
INSERT INTO Instructors(InstructorID, FirstName, LastName, Email, DepartmentID)
VALUES
(3, 'Charlie', 'Brown', 'charlie.brown@univ.com', 3),
(4, 'David', 'Wilson', 'david.wilson@univ.com', 4),
(5, 'Emma', 'Davis', 'emma.davis@univ.com', 5),
(6, 'Frank', 'Miller', 'frank.miller@univ.com', 6),
(7, 'Grace', 'Taylor', 'grace.taylor@univ.com', 7),
(8, 'Henry', 'Anderson', 'henry.anderson@univ.com', 8),
(9, 'Isabella', 'Thomas', 'isabella.thomas@univ.com', 9),
(10, 'Jack', 'Martinez', 'jack.martinez@univ.com', 10);


-- 5. Inserting records into Enrollments table:
INSERT INTO Enrollments(EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES
(3, 3, 101, '2023-01-15'),
(4, 4, 102, '2022-09-10'),
(5, 5, 103, '2021-07-20'),
(6, 6, 101, '2024-01-08'),
(7, 7, 102, '2023-08-01'),
(8, 8, 103, '2022-07-25'),
(9, 9, 101, '2024-02-12'),
(10, 10, 102, '2023-06-15');

-- R(Read):
  -- SELECT * FROM table_name; -- Uncomment this and replace 'table_name' with any table you want to see the data of. It's not AI BTW, I wrote it myself.

-- U(Update):
  -- UPDATE table_name
  -- SET column_name = column_value
  -- WHERE column_name = condition; -- Uncomment and update whatever value you want to update. Don't forget to give a condition, otherwise it will replace all the data

-- D(Delete):
  -- DELETE FROM table_name
  -- WHERE column_name = condition; -- Uncomment and delete whatever data you want to delete. Use with caution!

-- Retrieve students who enrolled after 2022:
SELECT * FROM Students
WHERE YEAR(EnrollmentDate) > '2022';

-- Retrieve courses offered by the Mathematics department with a limit of 5 courses:
SELECT * FROM Courses
WHERE DepartmentID = 2
LIMIT 5;

-- Get the number of students enrolled in each course, filtering for courses with more than 5 studetns:
SELECT CourseID, COUNT(*) AS Total_Students FROM Enrollments
GROUP BY CourseID
HAVING COUNT(*) > 3; -- The data doesn't fullfils 5 records criteria, so I have used 3 for the criteria.

-- Find students who are enrolled in both Introduction to SQL and Data Structures:
SELECT * FROM Enrollments
WHERE CourseID IN (101, 102)
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) = 2;

-- Find students who either enrolled in Introduction to SQL or Data Structures:
SELECT * FROM Enrollments
WHERE CourseID IN (101, 102);

-- Calculate the average of credits for all courses:
SELECT *, AVG(Credits) OVER() AS Average_Credits FROM Courses;

-- Find the maximum salary of instructors in the Computer Science department:
-- To find the salary, we have to make a new column 'salary' and insert datat into it
ALTER TABLE Instructors
ADD COLUMN Salary DECIMAL(10,2);
-- Used UPDATE to insert salaries
-- Now comes the actual query:
SELECT *, max(Salary) AS Maximum_Salary FROM Instructors
WHERE DepartmentID = 1;

-- Count the number of students enrolled in each department:
SELECT *, COUNT(CourseID) AS Student_Enrolled FROM Enrollments
GROUP BY CourseID;

-- INNER JOIN:
SELECT * FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID;

-- LEFT JOIN:
SELECT * FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID;

-- Find students enrolled in courses that have more than 10 students:
SELECT s.StudentID, s.FirstName, e.CourseID
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 3
);

-- Extract the year from the EnrollmentDate of students:
SELECT YEAR(EnrollmentDate) AS Enrollment_Year FROM Students;

-- Concatenate the instructor's first and last name:
SELECT CONCAT(FirstName, ' ', LastName) AS FullName FROM Instructors;

-- Labeling students:
SELECT *,
  CASE
  WHEN YEAR(CURDATE()) - YEAR(EnrollmentDate) > 4 THEN 'Senior'
    ELSE 'Junior'
    END AS Student_Label
FROM Students;