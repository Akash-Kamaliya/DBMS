--LAB-4 UDF (User Defined Functions)

--Part – A

-- 1) Write a scalar function to print "Welcome to DBMS Lab".

CREATE FUNCTION FN_WELCOME_MESSAGE()
RETURNS VARCHAR(50)
AS
BEGIN
RETURN 'Welcome to DBMS Lab'
END;

-- 2) Write a scalar function to calculate simple interest.

CREATE FUNCTION FN_SIMPLE_INTEREST
(
@P FLOAT,
@R FLOAT,
@T FLOAT
)
RETURNS FLOAT
AS
BEGIN
RETURN (@P*@R*@T)/100
END;

-- 3) Function to Get Difference in Days Between Two Given Dates

CREATE FUNCTION FN_DATE_DIFFERENCE
(
@Date1 DATE,
@Date2 DATE
)
RETURNS INT
AS
BEGIN
RETURN DATEDIFF(DAY,@Date1,@Date2)
END;

-- 4) Write a scalar function which returns the sum of Credits for two given CourseIDs.

CREATE FUNCTION FN_SUM_CREDITS
(
@Course1 VARCHAR(10),
@Course2 VARCHAR(10)
)
RETURNS INT
AS
BEGIN

DECLARE @Total INT

SELECT @Total =
(SELECT CourseCredits FROM COURSE WHERE CourseID=@Course1)
+
(SELECT CourseCredits FROM COURSE WHERE CourseID=@Course2)

RETURN @Total

END;

-- 5) Write a function to check whether the given number is ODD or EVEN.

CREATE FUNCTION FN_ODD_EVEN
(
@Num INT
)
RETURNS VARCHAR(10)
AS
BEGIN

IF(@Num % 2 = 0)
RETURN 'EVEN'
ELSE
RETURN 'ODD'

END;

-- 6) Write a function to print number from 1 to N. (Using while loop)

CREATE FUNCTION FN_PRINT_NUMBERS
(
@N INT
)
RETURNS VARCHAR(500)
AS
BEGIN

DECLARE @I INT = 1
DECLARE @Result VARCHAR(500)=''

WHILE(@I<=@N)
BEGIN
SET @Result=@Result + CAST(@I AS VARCHAR)+' '
SET @I=@I+1
END

RETURN @Result

END;

-- 7) Write a scalar function to calculate factorial of total credits for a given CourseID.

CREATE FUNCTION FN_FACTORIAL_CREDITS
(
@CourseID VARCHAR(10)
)
RETURNS INT
AS
BEGIN

DECLARE @Credits INT
DECLARE @Fact INT=1
DECLARE @I INT=1

SELECT @Credits=CourseCredits
FROM COURSE
WHERE CourseID=@CourseID

WHILE(@I<=@Credits)
BEGIN
SET @Fact=@Fact*@I
SET @I=@I+1
END

RETURN @Fact

END;

-- 8) Write a scalar function to check whether a given EnrollmentYear is in the past, current or future (Case statement)

CREATE FUNCTION FN_YEAR_STATUS
(
@Year INT
)
RETURNS VARCHAR(20)
AS
BEGIN

DECLARE @Result VARCHAR(20)

SET @Result=
CASE
WHEN @Year < YEAR(GETDATE()) THEN 'Past'
WHEN @Year = YEAR(GETDATE()) THEN 'Current'
ELSE 'Future'
END

RETURN @Result

END;

-- 9) Write a table-valued function that returns details of students whose names start with a given letter.

CREATE FUNCTION FN_STUDENT_BY_LETTER
(
@Letter CHAR(1)
)
RETURNS TABLE
AS
RETURN
(
SELECT *
FROM STUDENT
WHERE StuName LIKE @Letter + '%'
);

-- 10) Write a table-valued function that returns unique department names from the STUDENT table.

CREATE FUNCTION FN_UNIQUE_DEPARTMENTS()
RETURNS TABLE
AS
RETURN
(
SELECT DISTINCT StuDepartment
FROM STUDENT
);

--Part - B

-- 11) Write a scalar function that calculates age in years given a DateOfBirth.

CREATE FUNCTION FN_CALCULATE_AGE
(
@DOB DATE
)
RETURNS INT
AS
BEGIN

RETURN DATEDIFF(YEAR,@DOB,GETDATE())

END;

-- 12) Write a scalar function to check whether given number is palindrome or not.

CREATE FUNCTION FN_PALINDROME
(
@Num INT
)
RETURNS VARCHAR(20)
AS
BEGIN

DECLARE @Original INT=@Num
DECLARE @Reverse INT=0
DECLARE @Rem INT

WHILE(@Num>0)
BEGIN
SET @Rem=@Num%10
SET @Reverse=@Reverse*10+@Rem
SET @Num=@Num/10
END

IF(@Original=@Reverse)
RETURN 'Palindrome'
ELSE
RETURN 'Not Palindrome'

END;

-- 13) Write a scalar function to calculate the sum of Credits for all courses in the 'CSE' department.

CREATE FUNCTION FN_CSE_TOTAL_CREDITS()
RETURNS INT
AS
BEGIN

DECLARE @Total INT

SELECT @Total=SUM(CourseCredits)
FROM COURSE
WHERE CourseDepartment='CSE'

RETURN @Total

END;

-- 14) Write a table-valued function that returns all courses taught by faculty with a specific designation.

CREATE FUNCTION FN_COURSE_BY_DESIGNATION
(
@Designation VARCHAR(50)
)
RETURNS TABLE
AS
RETURN
(
SELECT C.CourseName,F.FacultyDesignation
FROM COURSE C
JOIN COURSE_ASSIGNMENT CA ON C.CourseID=CA.CourseID
JOIN FACULTY F ON F.FacultyID=CA.FacultyID
WHERE F.FacultyDesignation=@Designation
);

--Part - C

-- 15) Write a scalar function that accepts StudentID and returns their total enrolled credits (sum of credits from all active enrollments).

CREATE FUNCTION FN_TOTAL_ACTIVE_CREDITS
(
@StudentID INT
)
RETURNS INT
AS
BEGIN

DECLARE @Total INT

SELECT @Total=SUM(C.CourseCredits)
FROM ENROLLMENT E
JOIN COURSE C ON C.CourseID=E.CourseID
WHERE E.StudentID=@StudentID
AND E.EnrollmentStatus='Active'

RETURN @Total

END;

-- 16) Write a scalar function that accepts two dates (joining date range) and returns the count of faculty who joined in that period.

CREATE FUNCTION FN_FACULTY_JOIN_COUNT
(
@FromDate DATE,
@ToDate DATE
)
RETURNS INT
AS
BEGIN

DECLARE @Total INT

SELECT @Total=COUNT(*)
FROM FACULTY
WHERE FacultyJoiningDate BETWEEN @FromDate AND @ToDate

RETURN @Total

END;

