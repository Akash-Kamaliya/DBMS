-- LAB-5 Cursor

--Part – A

-- 1) Create a cursor Course_Cursor to fetch all rows from COURSE table and display them.

DECLARE @CourseID VARCHAR(10), @CourseName VARCHAR(100), @Credits INT

DECLARE Course_Cursor CURSOR FOR
SELECT CourseID, CourseName, CourseCredits
FROM COURSE

OPEN Course_Cursor

FETCH NEXT FROM Course_Cursor INTO @CourseID,@CourseName,@Credits

WHILE @@FETCH_STATUS = 0
BEGIN
PRINT @CourseID + ' ' + @CourseName + ' ' + CAST(@Credits AS VARCHAR)

FETCH NEXT FROM Course_Cursor INTO @CourseID,@CourseName,@Credits
END

CLOSE Course_Cursor
DEALLOCATE Course_Cursor

-- 2) Create a cursor Student_Cursor_Fetch to fetch records in form of StudentID_StudentName (Example: 1_Raj Patel).

DECLARE @StudentID INT, @StudentName VARCHAR(100)

DECLARE Student_Cursor_Fetch CURSOR FOR
SELECT StudentID, StuName
FROM STUDENT

OPEN Student_Cursor_Fetch

FETCH NEXT FROM Student_Cursor_Fetch INTO @StudentID,@StudentName

WHILE @@FETCH_STATUS = 0
BEGIN
PRINT CAST(@StudentID AS VARCHAR) + '_' + @StudentName

FETCH NEXT FROM Student_Cursor_Fetch INTO @StudentID,@StudentName
END

CLOSE Student_Cursor_Fetch
DEALLOCATE Student_Cursor_Fetch

-- 3) Create a cursor to find and display all courses with Credits greater than 3.

DECLARE @CID VARCHAR(10), @CName VARCHAR(100)

DECLARE Course_Cursor2 CURSOR FOR
SELECT CourseID, CourseName
FROM COURSE
WHERE CourseCredits > 3

OPEN Course_Cursor2

FETCH NEXT FROM Course_Cursor2 INTO @CID,@CName

WHILE @@FETCH_STATUS = 0
BEGIN
PRINT @CID + ' ' + @CName

FETCH NEXT FROM Course_Cursor2 INTO @CID,@CName
END

CLOSE Course_Cursor2
DEALLOCATE Course_Cursor2

-- 4) Create a cursor to display all students who enrolled in year 2021 or later.

DECLARE @SID INT, @SName VARCHAR(100)

DECLARE Student_Cursor CURSOR FOR
SELECT StudentID, StuName
FROM STUDENT
WHERE StuEnrollmentYear >= 2021

OPEN Student_Cursor

FETCH NEXT FROM Student_Cursor INTO @SID,@SName

WHILE @@FETCH_STATUS = 0
BEGIN
PRINT CAST(@SID AS VARCHAR) + ' ' + @SName

FETCH NEXT FROM Student_Cursor INTO @SID,@SName
END

CLOSE Student_Cursor
DEALLOCATE Student_Cursor

-- 5) Create a cursor Course_CursorUpdate that retrieves all courses and increases Credits by 1 for courses with Credits less than 4.

DECLARE @CourseID2 VARCHAR(10), @Credit INT

DECLARE Course_CursorUpdate CURSOR FOR
SELECT CourseID, CourseCredits
FROM COURSE

OPEN Course_CursorUpdate

FETCH NEXT FROM Course_CursorUpdate INTO @CourseID2,@Credit

WHILE @@FETCH_STATUS = 0
BEGIN

IF(@Credit < 4)
BEGIN
UPDATE COURSE
SET CourseCredits = CourseCredits + 1
WHERE CourseID = @CourseID2
END

FETCH NEXT FROM Course_CursorUpdate INTO @CourseID2,@Credit
END

CLOSE Course_CursorUpdate
DEALLOCATE Course_CursorUpdate

-- 6) Create a Cursor to fetch Student Name with Course Name (Example: Raj Patel is enrolled in Database Management System)

DECLARE @StudentName2 VARCHAR(100), @CourseName2 VARCHAR(100)

DECLARE Enrollment_Cursor CURSOR FOR
SELECT S.StuName, C.CourseName
FROM STUDENT S
JOIN ENROLLMENT E ON S.StudentID = E.StudentID
JOIN COURSE C ON C.CourseID = E.CourseID

OPEN Enrollment_Cursor

FETCH NEXT FROM Enrollment_Cursor INTO @StudentName2,@CourseName2

WHILE @@FETCH_STATUS = 0
BEGIN
PRINT @StudentName2 + ' is enrolled in ' + @CourseName2

FETCH NEXT FROM Enrollment_Cursor INTO @StudentName2,@CourseName2
END

CLOSE Enrollment_Cursor
DEALLOCATE Enrollment_Cursor

-- 7) Create a cursor to insert data into new table if student belong to ‘CSE’ department. (create new table CSEStudent with relevant columns)

CREATE TABLE CSEStudent
(
StudentID INT,
StuName VARCHAR(100),
StuDepartment VARCHAR(50)
)

DECLARE @SID2 INT, @SName2 VARCHAR(100), @Dept VARCHAR(50)

DECLARE CSE_Cursor CURSOR FOR
SELECT StudentID, StuName, StuDepartment
FROM STUDENT

OPEN CSE_Cursor

FETCH NEXT FROM CSE_Cursor INTO @SID2,@SName2,@Dept

WHILE @@FETCH_STATUS = 0
BEGIN

IF(@Dept = 'CSE')
BEGIN
INSERT INTO CSEStudent VALUES(@SID2,@SName2,@Dept)
END

FETCH NEXT FROM CSE_Cursor INTO @SID2,@SName2,@Dept
END

CLOSE CSE_Cursor
DEALLOCATE CSE_Cursor

--Part – B

-- 8) Create a cursor to update all NULL grades to 'F' for enrollments with Status 'Completed'

DECLARE @EnrollID INT, @Grade VARCHAR(2), @Status VARCHAR(20)

DECLARE Grade_Cursor CURSOR FOR
SELECT EnrollmentID, Grade, EnrollmentStatus
FROM ENROLLMENT

OPEN Grade_Cursor

FETCH NEXT FROM Grade_Cursor INTO @EnrollID,@Grade,@Status

WHILE @@FETCH_STATUS = 0
BEGIN

IF(@Grade IS NULL AND @Status = 'Completed')
BEGIN
UPDATE ENROLLMENT
SET Grade = 'F'
WHERE EnrollmentID = @EnrollID
END

FETCH NEXT FROM Grade_Cursor INTO @EnrollID,@Grade,@Status
END

CLOSE Grade_Cursor
DEALLOCATE Grade_Cursor

-- 9) Cursor to show Faculty with Course they teach (EX: Dr. Sheth teaches Data structure)

DECLARE @FacultyName VARCHAR(100), @CourseName3 VARCHAR(100)

DECLARE Faculty_Cursor CURSOR FOR
SELECT F.FacultyName, C.CourseName
FROM FACULTY F
JOIN COURSE_ASSIGNMENT CA ON F.FacultyID = CA.FacultyID
JOIN COURSE C ON C.CourseID = CA.CourseID

OPEN Faculty_Cursor

FETCH NEXT FROM Faculty_Cursor INTO @FacultyName,@CourseName3

WHILE @@FETCH_STATUS = 0
BEGIN
PRINT @FacultyName + ' teaches ' + @CourseName3

FETCH NEXT FROM Faculty_Cursor INTO @FacultyName,@CourseName3
END

CLOSE Faculty_Cursor
DEALLOCATE Faculty_Cursor

--Part – C

-- 10) Cursor to calculate total credits per student (Example: Raj Patel has total credits = 15)

DECLARE @StuName VARCHAR(100), @TotalCredits INT

DECLARE Credit_Cursor CURSOR FOR
SELECT S.StuName, SUM(C.CourseCredits)
FROM STUDENT S
JOIN ENROLLMENT E ON S.StudentID = E.StudentID
JOIN COURSE C ON C.CourseID = E.CourseID
GROUP BY S.StuName

OPEN Credit_Cursor

FETCH NEXT FROM Credit_Cursor INTO @StuName,@TotalCredits

WHILE @@FETCH_STATUS = 0
BEGIN
PRINT @StuName + ' has total credits = ' + CAST(@TotalCredits AS VARCHAR)

FETCH NEXT FROM Credit_Cursor INTO @StuName,@TotalCredits
END

CLOSE Credit_Cursor
DEALLOCATE Credit_Cursor

