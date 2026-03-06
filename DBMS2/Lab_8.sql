-- LAB-8 Exception Handling

--Part A

-- 1) Handle Divide by Zero Error and Print message like:
-- Error occurs that is - Divide by zero error.

BEGIN TRY
DECLARE @A INT = 10
DECLARE @B INT = 0

SELECT @A/@B
END TRY

BEGIN CATCH
PRINT 'Error occurs that is - Divide by zero error.'
END CATCH

-- 2) Try to convert string to integer and handle the error using try…catch block.

BEGIN TRY

DECLARE @Value VARCHAR(10) = 'ABC'
DECLARE @Number INT

SET @Number = CAST(@Value AS INT)

PRINT @Number

END TRY

BEGIN CATCH

PRINT 'Conversion Error: Cannot convert string to integer.'

END CATCH

-- 3) Create a procedure that prints the sum of two numbers:
-- take both numbers as integer & handle exception with all error functions
-- if any one enters string value in numbers otherwise print result.

CREATE PROCEDURE SP_SUM_TWO_NUMBERS
@A INT,
@B INT
AS
BEGIN

BEGIN TRY

DECLARE @Result INT
SET @Result = @A + @B

PRINT 'Sum = ' + CAST(@Result AS VARCHAR)

END TRY

BEGIN CATCH

PRINT 'Error Message : ' + ERROR_MESSAGE()
PRINT 'Error Number : ' + CAST(ERROR_NUMBER() AS VARCHAR)
PRINT 'Severity : ' + CAST(ERROR_SEVERITY() AS VARCHAR)
PRINT 'State : ' + CAST(ERROR_STATE() AS VARCHAR)

END CATCH

END;

-- 4) Handle a Primary Key Violation while inserting data into student table
-- and print the error details such as the error message, error number,
-- severity, and state.

BEGIN TRY

INSERT INTO STUDENT VALUES
(1,'Test Student','test@univ.edu','9999999999','CSE','2000-01-01',2020)

END TRY

BEGIN CATCH

PRINT 'Error Message : ' + ERROR_MESSAGE()
PRINT 'Error Number : ' + CAST(ERROR_NUMBER() AS VARCHAR)
PRINT 'Severity : ' + CAST(ERROR_SEVERITY() AS VARCHAR)
PRINT 'State : ' + CAST(ERROR_STATE() AS VARCHAR)

END CATCH

-- 5) Throw custom exception using stored procedure which accepts StudentID as input
-- & that throws Error like no StudentID is available in database.

CREATE PROCEDURE SP_CHECK_STUDENT
@StuID INT
AS
BEGIN

IF NOT EXISTS (SELECT * FROM STUDENT WHERE StudentID=@StuID)
BEGIN
THROW 50001, 'No StudentID is available in database.',1
END
ELSE
BEGIN
PRINT 'Student exists.'
END

END;

-- 6) Handle a Foreign Key Violation while inserting data into Enrollment table
-- and print appropriate error message.

BEGIN TRY

INSERT INTO ENROLLMENT(StudentID,CourseID,EnrollmentDate,Grade,EnrollmentStatus)
VALUES (999,'CS101',GETDATE(),'A','Completed')

END TRY

BEGIN CATCH

PRINT 'Foreign Key Violation Occurred'
PRINT ERROR_MESSAGE()

END CATCH

-- Part – B

-- 7) Handle Invalid Date Format

BEGIN TRY

DECLARE @Date DATE
SET @Date = CAST('31-31-2024' AS DATE)

END TRY

BEGIN CATCH

PRINT 'Invalid Date Format'
PRINT ERROR_MESSAGE()

END CATCH

-- 8) Procedure to Update faculty’s Email with Error Handling.

CREATE PROCEDURE SP_UPDATE_FACULTY_EMAIL
@FacultyID INT,
@Email VARCHAR(100)
AS
BEGIN

BEGIN TRY

UPDATE FACULTY
SET FacultyEmail=@Email
WHERE FacultyID=@FacultyID

PRINT 'Email Updated Successfully'

END TRY

BEGIN CATCH

PRINT 'Error Updating Email'
PRINT ERROR_MESSAGE()

END CATCH

END;

-- 9) Throw custom exception that throws error if the data is invalid.

CREATE PROCEDURE SP_VALIDATE_DATA
@Value INT
AS
BEGIN

IF(@Value < 0)
BEGIN
THROW 50002,'Invalid Data Entered',1
END
ELSE
BEGIN
PRINT 'Valid Data'
END

END;

--Part – C

-- 10) Write a script that checks if a faculty’s salary is NULL.
-- If it is, use RAISERROR to show a message with a severity of 16.
-- (Note: Do not use any table)

DECLARE @Salary INT
SET @Salary = NULL

IF @Salary IS NULL
BEGIN
RAISERROR ('Faculty salary cannot be NULL',16,1)
END

