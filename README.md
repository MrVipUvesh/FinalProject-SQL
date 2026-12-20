# Student Management Database – SQL Final Project

## Project Overview

The **Student Management Database** is a MySQL-based database management project designed to store, organize, and manage student, course, instructor, enrollment, and department information.

This project demonstrates practical implementation of SQL concepts, including database creation, table relationships, data manipulation, CRUD operations, filtering, aggregate functions, joins, subqueries, window functions, string functions, date functions, and conditional statements.

The primary objective is to understand how relational databases work and how SQL queries can be used to retrieve meaningful information from interconnected tables.

## Objectives

- Create and manage a relational database using MySQL.
- Design tables with appropriate primary keys and foreign key constraints.
- Insert and maintain records across multiple interconnected tables.
- Perform CRUD (Create, Read, Update, Delete) operations.
- Retrieve records using filtering and sorting conditions.
- Analyze student enrollments using aggregate functions.
- Understand relationships between tables using different types of JOIN operations.
- Apply subqueries and window functions to solve practical problems.
- Use date, string, and conditional functions for data transformation.

## Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Relational Database Management System |
| SQL | Database creation, manipulation, and querying |
| MySQL Workbench | Writing and executing SQL queries |

## Database Information

**Database Name:** `FinalProject`

The database consists of five interconnected tables:

1. Students
2. Courses
3. Instructors
4. Enrollments
5. Departments

## Database Schema

### 1. Students

Stores personal and academic information about students.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| StudentID | INT | PRIMARY KEY | Unique student identifier |
| FirstName | VARCHAR(20) | NOT NULL | Student's first name |
| LastName | VARCHAR(20) | NOT NULL | Student's last name |
| Email | VARCHAR(100) | UNIQUE | Student's email address |
| BirthDate | DATE | — | Student's date of birth |
| EnrollmentDate | DATE | — | Student's enrollment date |

### 2. Courses

Stores information about the courses offered by different departments.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| CourseID | INT | PRIMARY KEY | Unique course identifier |
| CourseName | VARCHAR(20) | NOT NULL | Name of the course |
| DepartmentID | INT | FOREIGN KEY | Associated department |
| Credits | INT | — | Course credit value |

### 3. Instructors

Stores instructor details and their department assignments.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| InstructorID | INT | PRIMARY KEY | Unique instructor identifier |
| FirstName | VARCHAR(20) | NOT NULL | Instructor's first name |
| LastName | VARCHAR(20) | NOT NULL | Instructor's last name |
| Email | VARCHAR(100) | UNIQUE | Instructor's email address |
| DepartmentID | INT | FOREIGN KEY | Associated department |
| Salary | DECIMAL(10,2) | — | Instructor's salary |

### 4. Enrollments

Maintains student enrollment records and connects students with their selected courses.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| EnrollmentID | INT | PRIMARY KEY | Unique enrollment identifier |
| StudentID | INT | FOREIGN KEY | References Students |
| CourseID | INT | FOREIGN KEY | References Courses |
| EnrollmentDate | DATE | — | Date of enrollment |

### 5. Departments

Stores information about the academic departments.

| Column Name | Data Type | Constraint | Description |
|---|---|---|---|
| DepartmentID | INT | PRIMARY KEY | Unique department identifier |
| DepartmentName | VARCHAR(20) | NOT NULL | Name of the department |

## Table Relationships

The database uses primary keys and foreign keys to maintain referential integrity.

| Parent Table | Child Table | Relationship |
|---|---|---|
| Departments | Courses | One-to-Many |
| Departments | Instructors | One-to-Many |
| Students | Enrollments | One-to-Many |
| Courses | Enrollments | One-to-Many |

**Relationship Explanation:**

- One department can offer multiple courses.
- One department can have multiple instructors.
- One student can have multiple enrollment records.
- One course can have multiple enrolled students.

The Enrollments table acts as a linking table between Students and Courses.

## Sample Dataset

The project contains the following sample records after executing the insertion queries:

| Table | Total Records |
|---|---:|
| Students | 10 |
| Courses | 3 |
| Instructors | 10 |
| Enrollments | 10 |
| Departments | 10 |
| **Total** | **43** |

The dataset includes sample student profiles, course information, instructor details, department information, and enrollment records.

The instructor salary column is added separately using `ALTER TABLE` and populated using `UPDATE`.

## SQL Concepts Implemented

### 1. Database and Table Creation (DDL)

Data Definition Language (DDL) is used to create and modify database structures.

Concepts implemented:

- `CREATE DATABASE`
- `USE`
- `CREATE TABLE`
- `PRIMARY KEY`
- `FOREIGN KEY`
- `NOT NULL`
- `UNIQUE`
- `ALTER TABLE`
- `ADD COLUMN`

### 2. Data Manipulation (DML)

Data Manipulation Language (DML) is used to insert, retrieve, modify, and delete records.

Concepts implemented:

- `INSERT INTO`
- `SELECT`
- `UPDATE`
- `DELETE`
- `WHERE`

### 3. CRUD Operations

The project demonstrates all four fundamental database operations.

| Operation | SQL Command | Purpose |
|---|---|---|
| Create | INSERT | Add new records |
| Read | SELECT | Retrieve existing records |
| Update | UPDATE | Modify existing records |
| Delete | DELETE | Remove existing records |

### 4. Filtering and Limiting Records

Queries are implemented using:

- `WHERE`
- `IN`
- `LIMIT`
- Comparison operators
- Logical conditions

**Example:** Retrieve students enrolled after 2022.

```sql
SELECT * FROM Students
WHERE YEAR(EnrollmentDate) > 2022;
```

**Example:** Retrieve courses from the Mathematics department with a maximum of five records.

```sql
SELECT * FROM Courses
WHERE DepartmentID = 2
LIMIT 5;
```

### 5. Aggregate Functions

Aggregate functions perform calculations on multiple records.

| Function | Purpose |
|---|---|
| COUNT() | Counts records |
| AVG() | Calculates average |
| MAX() | Finds maximum value |
| MIN() | Finds minimum value |
| SUM() | Calculates total |

**Example:** Count students enrolled in each course.

```sql
SELECT CourseID, COUNT(*) AS Total_Students
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(*) > 3;
```

### 6. GROUP BY and HAVING

- `GROUP BY` groups records based on common values.
- `HAVING` filters grouped results based on aggregate conditions.

**Example:** Find courses with more than three enrollment records.

```sql
SELECT CourseID, COUNT(*) AS Total_Students
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(*) > 3;
```

### 7. Subqueries

Subqueries are queries nested inside another SQL query.

**Example:** Find students enrolled in courses having more than three students.

```sql
SELECT s.StudentID, s.FirstName, e.CourseID
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 3
);
```

### 8. JOIN Operations

JOIN operations combine records from multiple related tables.

**INNER JOIN**

Returns matching records from both tables.

```sql
SELECT *
FROM Students s
INNER JOIN Enrollments e
ON s.StudentID = e.StudentID;
```

**LEFT JOIN**

Returns all records from the left table and matching records from the right table.

```sql
SELECT *
FROM Students s
LEFT JOIN Enrollments e
ON s.StudentID = e.StudentID;
```

### 9. Window Functions

Window functions perform calculations across related rows without collapsing the result into a single row.

**Example:** Calculate the average credits for all courses.

```sql
SELECT *,
AVG(Credits) OVER() AS Average_Credits
FROM Courses;
```

**Example:** Calculate the running total of student enrollments.

```sql
SELECT
    EnrollmentID,
    StudentID,
    CourseID,
    EnrollmentDate,
    COUNT(*) OVER(ORDER BY EnrollmentID) AS Running_Total
FROM Enrollments;
```

### 10. Date Functions

Date functions extract and calculate information from date values.

Functions implemented:

- `YEAR()`
- `CURDATE()`
- `DATEDIFF()`
- `TIMESTAMPDIFF()`

**Example:** Extract the enrollment year.

```sql
SELECT YEAR(EnrollmentDate) AS Enrollment_Year
FROM Students;
```

### 11. String Functions

String functions manipulate and combine text values.

**Example:** Concatenate instructor first and last names.

```sql
SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;
```

### 12. Conditional Statements

The `CASE` expression applies conditional logic to SQL queries.

**Example:** Label students as Senior or Junior based on enrollment year.

```sql
SELECT *,
CASE
    WHEN YEAR(CURDATE()) - YEAR(EnrollmentDate) > 4
    THEN 'Senior'
    ELSE 'Junior'
END AS Student_Label
FROM Students;
```

## Additional Database Operations

### Adding a Salary Column

The instructor table is modified to include a salary field.

```sql
ALTER TABLE Instructors
ADD COLUMN Salary DECIMAL(10,2);
```

### Updating Instructor Salaries

Existing instructor records are updated using the `UPDATE` statement and `CASE` expression.

```sql
UPDATE Instructors
SET Salary = CASE InstructorID
    WHEN 1 THEN 45000
    WHEN 2 THEN 55000
    WHEN 3 THEN 60000
    WHEN 4 THEN 48000
    WHEN 5 THEN 65000
    WHEN 6 THEN 52000
    WHEN 7 THEN 70000
    WHEN 8 THEN 58000
    WHEN 9 THEN 75000
    WHEN 10 THEN 62000
END
WHERE InstructorID BETWEEN 1 AND 10;
```

### Finding Maximum Instructor Salary

```sql
SELECT MAX(Salary) AS Maximum_Salary
FROM Instructors
WHERE DepartmentID = 1;
```

This retrieves the highest instructor salary in the Computer Science department.

## Project Structure

```text
FinalProject/
│
├── README.md
│
└── FinalProject.sql
```

- `README.md` – Project documentation and SQL concepts.
- `FinalProject.sql` – Database creation, sample data insertion, CRUD operations, and analytical queries.

## Learning Outcomes

Through this project, I gained practical experience in:

1. Designing relational database structures.
2. Creating tables with primary and foreign key constraints.
3. Understanding relationships between multiple tables.
4. Performing CRUD operations using SQL.
5. Filtering and retrieving specific records.
6. Applying aggregate functions for data analysis.
7. Using GROUP BY and HAVING for grouped calculations.
8. Combining related tables using INNER JOIN and LEFT JOIN.
9. Writing nested queries using subqueries.
10. Implementing window functions for running totals and averages.
11. Extracting and manipulating date and string values.
12. Applying conditional logic using CASE expressions.

## Conclusion

The Student Management Database project provides practical exposure to relational database management using MySQL.

It demonstrates how multiple interconnected tables can be designed, populated, and queried to manage academic information efficiently.

By implementing database operations and analytical queries, this project helped strengthen my understanding of SQL fundamentals and relational database concepts.

---

**Project Name:** Student Management Database – FinalProject  
**Database:** MySQL  
**Project Type:** SQL Database Management Project  
**Status:** Completed

## Author:
Uvesh Ansari
