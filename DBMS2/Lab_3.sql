--LAB-3 Advanced Stored Procedure

--Part A

-- 1. Create a stored procedure that accepts a date and returns all faculty members who joined on that
-- date.
CREATE PROCEDURE SP_FACULTY_BY_JOIN_DATE
@JoinDate DATE
AS
BEGIN
SELECT *
FROM FACULTY
WHERE FacultyJoiningDate = @JoinDate
END;

-- 2. Create a stored procedure for ENROLLMENT table where user enters either StudentID and returns
-- EnrollmentID, EnrollmentDate, Grade, and Status.
CREATE PROCEDURE SP_ENROLLMENT_BY_STUDENT
@StuID INT
AS
BEGIN
SELECT EnrollmentID, EnrollmentDate, Grade, EnrollmentStatus
FROM ENROLLMENT
WHERE StudentID = @StuID
END;
-- 3. Create a stored procedure that accepts two integers (min and max credits) and returns all courses
-- whose credits fall between these values.
CREATE PROCEDURE SP_COURSE_CREDIT_RANGE
@MinCredit INT,
@MaxCredit INT
AS
BEGIN
SELECT *
FROM COURSE
WHERE CourseCredits BETWEEN @MinCredit AND @MaxCredit
END;
-- 4. Create a stored procedure that accepts Course Name and returns the list of students enrolled in that
-- course.
CREATE PROCEDURE SP_STUDENTS_BY_COURSE
@CourseName VARCHAR(100)
AS
BEGIN
SELECT S.StuName
FROM STUDENT S
JOIN ENROLLMENT E ON S.StudentID = E.StudentID
JOIN COURSE C ON C.CourseID = E.CourseID
WHERE C.CourseName = @CourseName
END;
-- 5. Create a stored procedure that accepts Faculty Name and returns all course assignments.
CREATE PROCEDURE SP_COURSE_ASSIGNMENT_BY_FACULTY
@FacultyName VARCHAR(100)
AS
BEGIN
SELECT C.CourseName, CA.Semester, CA.Year, CA.ClassRoom
FROM COURSE_ASSIGNMENT CA
JOIN COURSE C ON C.CourseID = CA.CourseID
JOIN FACULTY F ON F.FacultyID = CA.FacultyID
WHERE F.FacultyName = @FacultyName
END;
-- 6. Create a stored procedure that accepts Semester number and Year, and returns all course
-- assignments with faculty and classroom details.
CREATE PROCEDURE SP_ASSIGNMENT_BY_SEM_YEAR
@Semester INT,
@Year INT
AS
BEGIN
SELECT C.CourseName, F.FacultyName, CA.ClassRoom
FROM COURSE_ASSIGNMENT CA
JOIN COURSE C ON C.CourseID = CA.CourseID
JOIN FACULTY F ON F.FacultyID = CA.FacultyID
WHERE CA.Semester = @Semester
AND CA.Year = @Year
END;

-- Part – B

-- 7. Create a stored procedure that accepts the first letter of Status ('A', 'C', 'D') and returns enrollment
-- details.
CREATE PROCEDURE SP_ENROLLMENT_STATUS
@StatusLetter CHAR(1)
AS
BEGIN
SELECT *
FROM ENROLLMENT
WHERE LEFT(EnrollmentStatus,1) = @StatusLetter
END;
-- 8. Create a stored procedure that accepts either Student Name OR Department Name and returns
-- student data accordingly.
CREATE PROCEDURE SP_STUDENT_NAME_OR_DEPT
@Name VARCHAR(100) = NULL,
@Dept VARCHAR(50) = NULL
AS
BEGIN
SELECT *
FROM STUDENT
WHERE StuName = @Name
OR StuDepartment = @Dept
END;
-- 9. Create a stored procedure that accepts CourseID and returns all students enrolled grouped by
-- enrollment status with counts.
CREATE PROCEDURE SP_COURSE_ENROLLMENT_STATUS
@CourseID VARCHAR(10)
AS
BEGIN
SELECT EnrollmentStatus, COUNT(*) AS TotalStudents
FROM ENROLLMENT
WHERE CourseID = @CourseID
GROUP BY EnrollmentStatus
END;

-- Part – C

-- 10. Create a stored procedure that accepts a year as input and returns all courses assigned to faculty in
-- that year with classroom details.
CREATE PROCEDURE SP_COURSE_ASSIGNMENT_YEAR
@Year INT
AS
BEGIN
SELECT C.CourseName, F.FacultyName, CA.ClassRoom
FROM COURSE_ASSIGNMENT CA
JOIN COURSE C ON C.CourseID = CA.CourseID
JOIN FACULTY F ON F.FacultyID = CA.FacultyID
WHERE CA.Year = @Year
END;
-- 11. Create a stored procedure that accepts From Date and To Date and returns all enrollments within
-- that range with student and course details.
CREATE PROCEDURE SP_ENROLLMENT_DATE_RANGE
@FromDate DATE,
@ToDate DATE
AS
BEGIN
SELECT S.StuName, C.CourseName, E.EnrollmentDate
FROM ENROLLMENT E
JOIN STUDENT S ON S.StudentID = E.StudentID
JOIN COURSE C ON C.CourseID = E.CourseID
WHERE E.EnrollmentDate BETWEEN @FromDate AND @ToDate
END;
-- 12. Create a stored procedure that accepts FacultyID and calculates their total teaching load (sum of
-- credits of all courses assigned).
CREATE PROCEDURE SP_FACULTY_TEACHING_LOAD
@FacultyID INT
AS
BEGIN
SELECT F.FacultyName,
SUM(C.CourseCredits) AS TotalCredits
FROM COURSE_ASSIGNMENT CA
JOIN COURSE C ON C.CourseID = CA.CourseID
JOIN FACULTY F ON F.FacultyID = CA.FacultyID
WHERE F.FacultyID = @FacultyID
GROUP BY F.FacultyName
END;