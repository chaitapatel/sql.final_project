CREATE DATABASE UniversityDB;
USE UniversityDB;
CREATE TABLE Students (
    StudentID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);
CREATE TABLE Courses (
    CourseID INT,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT
);

CREATE TABLE Instructors (
    InstructorID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT
);

CREATE TABLE Enrollments (
    EnrollmentID INT,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE
);

CREATE TABLE Departments (
    DepartmentID INT,
    DepartmentName VARCHAR(100)
);

INSERT INTO Students VALUES
(1, 'John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
(3, 'Rahul', 'Patel', 'rahul@email.com', '2001-03-10', '2023-08-01'),
(4, 'Priya', 'Shah', 'priya@email.com', '2000-06-15', '2023-08-01'),
(5, 'Amit', 'Mehta', 'amit@email.com', '2001-02-20', '2024-08-01'),
(6, 'Neha', 'Joshi', 'neha@email.com', '2000-09-12', '2024-08-01'),
(7, 'Karan', 'Desai', 'karan@email.com', '2001-11-05', '2024-08-01'),
(8, 'Riya', 'Patel', 'riya@email.com', '2002-01-18', '2024-08-01'),
(9, 'Arjun', 'Shah', 'arjun@email.com', '2001-07-22', '2024-08-01'),
(10, 'Mira', 'Mehta', 'mira@email.com', '2002-04-09', '2024-08-01'),
(11, 'Dev', 'Joshi', 'dev@email.com', '2001-12-11', '2024-08-01'),
(12, 'Isha', 'Desai', 'isha@email.com', '2002-05-14', '2024-08-01'),
(13, 'Jay', 'Patel', 'jay@email.com', '2001-08-19', '2024-08-01');

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures', 2, 4);

INSERT INTO Instructors VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1),
(2, 'Bob', 'Lee', 'bob.lee@univ.com', 2);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 3, 101, '2023-08-01'),
(4, 4, 101, '2023-08-01'),
(5, 5, 101, '2024-08-01'),
(6, 6, 101, '2024-08-01'),
(7, 7, 101, '2024-08-01'),
(8, 8, 101, '2024-08-01'),
(9, 9, 101, '2024-08-01'),
(10, 10, 101, '2024-08-01'),
(11, 11, 101, '2024-08-01'),
(12, 12, 101, '2024-08-01'),
(13, 13, 101, '2024-08-01');

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;
SELECT * FROM Departments;

# QUE1: CRUD OPERATIONS
INSERT INTO Students VALUES
(3, 'Rahul', 'Patel', 'rahul@email.com', '2001-03-10', '2023-08-01');
SELECT * FROM Students;

UPDATE Students
SET FirstName = 'Rahul Kumar'
WHERE StudentID = 3;

DELETE FROM Students
WHERE StudentID = 3;

# QUE 2: Students enrolled after 2022
SELECT * FROM Students
WHERE EnrollmentDate >= '2023-01-01';

# QUE 3: Courses offered by Mathematics department
SELECT Courses.* FROM Courses
INNER JOIN Departments
ON Courses.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Mathematics'
LIMIT 5;

# QUE 4: Number of students in each course,
-- showing courses with more than 5 students
SELECT CourseID, COUNT(StudentID) AS TotalStudents
FROM Enrollments
GROUP BY CourseID
HAVING COUNT(StudentID) > 5;

-- QUESTION 5: Students enrolled in BOTH courses
SELECT S.*
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY S.StudentID, S.FirstName, S.LastName,
         S.Email, S.BirthDate, S.EnrollmentDate
HAVING COUNT(DISTINCT C.CourseName) = 2;

# QUE 6: Students enrolled in EITHER course
SELECT DISTINCT S.*
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID
WHERE C.CourseName IN ('Introduction to SQL', 'Data Structures');

# QUE 7: Average credits of all courses
SELECT AVG(Credits) AS AverageCredits
FROM Courses;

-- ADD SALARY COLUMN
ALTER TABLE Instructors
ADD Salary DECIMAL(10,2);

-- UPDATE SALARY DATA
UPDATE Instructors
SET Salary = 50000
WHERE InstructorID = 1;

UPDATE Instructors
SET Salary = 60000
WHERE InstructorID = 2;

# QUE 8: MAXIMUM SALARY IN COMPUTER SCIENCE
SELECT MAX(I.Salary) AS MaximumSalary
FROM Instructors I
INNER JOIN Departments D
ON I.DepartmentID = D.DepartmentID
WHERE D.DepartmentName = 'Computer Science';

# QUE 9: Count students enrolled in each department
SELECT D.DepartmentName,
       COUNT(DISTINCT E.StudentID) AS TotalStudents
FROM Departments D
LEFT JOIN Courses C
ON D.DepartmentID = C.DepartmentID
LEFT JOIN Enrollments E
ON C.CourseID = E.CourseID
GROUP BY D.DepartmentID, D.DepartmentName;

# QUE 10: INNER JOIN students and courses
SELECT S.FirstName, S.LastName, C.CourseName
FROM Students S
INNER JOIN Enrollments E
ON S.StudentID = E.StudentID
INNER JOIN Courses C
ON E.CourseID = C.CourseID;

# QUE 11: LEFT JOIN all students and their courses
SELECT S.FirstName, S.LastName, C.CourseName
FROM Students S
LEFT JOIN Enrollments E
ON S.StudentID = E.StudentID
LEFT JOIN Courses C
ON E.CourseID = C.CourseID;

# QUE 12: Students in courses having more than 10 students
SELECT * FROM Students
WHERE StudentID IN (
    SELECT E.StudentID
    FROM Enrollments E
    WHERE E.CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

# QUE 13: Extract year from EnrollmentDate
SELECT EnrollmentID,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Enrollments;

# QUE14: Concatenate instructor first and last name
SELECT CONCAT(FirstName, ' ', LastName) AS InstructorName
FROM Instructors;

# QUE 15: Running total of students enrolled
SELECT EnrollmentID, StudentID, CourseID,
       COUNT(*) OVER (
           ORDER BY EnrollmentID
       ) AS RunningTotal
FROM Enrollments;

# QUE 16: CASE expression - Senior or Junior
SELECT StudentID, FirstName, LastName,
       EnrollmentDate,
       CASE
           WHEN YEAR(EnrollmentDate) <= 2022 THEN 'Senior'
           ELSE 'Junior'
       END AS StudentStatus
FROM Students;
