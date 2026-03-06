--LAB-7 Trigger (Instead Of Trigger)

-- Table : Log(LogMessage varchar(100), logDate Datetime)

CREATE TABLE Log
(
LogMessage VARCHAR(100),
LogDate DATETIME
);


--Part A

-- 1) Create trigger for blocking student deletion.

CREATE TRIGGER TR_BLOCK_STUDENT_DELETE
ON STUDENT
INSTEAD OF DELETE
AS
BEGIN
PRINT 'Student deletion is not allowed.'
END;

-- 2) Create trigger for making course read-only.

CREATE TRIGGER TR_COURSE_READONLY
ON COURSE
INSTEAD OF INSERT, UPDATE, DELETE
AS
BEGIN
PRINT 'COURSE table is read-only. No changes allowed.'
END;

-- 3) Create trigger for preventing faculty removal.

CREATE TRIGGER TR_PREVENT_FACULTY_DELETE
ON FACULTY
INSTEAD OF DELETE
AS
BEGIN
PRINT 'Faculty removal is not permitted.'
END;

-- 4) Create instead of trigger to log all operations on COURSE (INSERT/UPDATE/DELETE) into Log table.
-- (Example: INSERT/UPDATE/DELETE operations are blocked for you in course table)

CREATE TRIGGER TR_LOG_COURSE_OPERATION
ON COURSE
INSTEAD OF INSERT, UPDATE, DELETE
AS
BEGIN

IF EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
INSERT INTO Log VALUES ('UPDATE operation attempted on COURSE table',GETDATE())

ELSE IF EXISTS (SELECT * FROM inserted)
INSERT INTO Log VALUES ('INSERT operation attempted on COURSE table',GETDATE())

ELSE IF EXISTS (SELECT * FROM deleted)
INSERT INTO Log VALUES ('DELETE operation attempted on COURSE table',GETDATE())

PRINT 'Operation blocked but logged.'

END;

-- 5) Create trigger to Block student to update their enrollment year and print message
-- ‘students are not allowed to update their enrollment year’

CREATE TRIGGER TR_BLOCK_ENROLLMENTYEAR_UPDATE
ON STUDENT
INSTEAD OF UPDATE
AS
BEGIN

IF UPDATE(StuEnrollmentYear)
BEGIN
PRINT 'Students are not allowed to update their enrollment year.'
END
ELSE
BEGIN
UPDATE STUDENT
SET StuName = i.StuName,
StuEmail = i.StuEmail,
StuPhone = i.StuPhone,
StuDepartment = i.StuDepartment,
StuDateOfBirth = i.StuDateOfBirth
FROM inserted i
WHERE STUDENT.StudentID = i.StudentID
END

END;

-- 6) Create trigger for student age validation (Min 18).

CREATE TRIGGER TR_STUDENT_AGE_VALIDATION
ON STUDENT
INSTEAD OF INSERT
AS
BEGIN

IF EXISTS
(
SELECT *
FROM inserted
WHERE DATEDIFF(YEAR,StuDateOfBirth,GETDATE()) < 18
)
BEGIN
PRINT 'Student age must be at least 18 years.'
END
ELSE
BEGIN
INSERT INTO STUDENT
SELECT * FROM inserted
END

END;

--Part - B

-- 7) Create trigger for unique faculty’s email check.

CREATE TRIGGER TR_UNIQUE_FACULTY_EMAIL
ON FACULTY
INSTEAD OF INSERT
AS
BEGIN

IF EXISTS
(
SELECT *
FROM FACULTY F
JOIN inserted I
ON F.FacultyEmail = I.FacultyEmail
)
BEGIN
PRINT 'Duplicate faculty email not allowed.'
END
ELSE
BEGIN
INSERT INTO FACULTY
SELECT * FROM inserted
END

END;

-- 8) Create trigger for preventing duplicate enrollment.

CREATE TRIGGER TR_PREVENT_DUPLICATE_ENROLLMENT
ON ENROLLMENT
INSTEAD OF INSERT
AS
BEGIN

IF EXISTS
(
SELECT *
FROM ENROLLMENT E
JOIN inserted I
ON E.StudentID = I.StudentID
AND E.CourseID = I.CourseID
)
BEGIN
PRINT 'Duplicate enrollment not allowed.'
END
ELSE
BEGIN
INSERT INTO ENROLLMENT
SELECT * FROM inserted
END

END;

--Part - C

-- 9) Create trigger to Allow enrolment in month from Jan to August,
-- otherwise print message enrolment closed.

CREATE TRIGGER TR_ENROLLMENT_MONTH_CHECK
ON ENROLLMENT
INSTEAD OF INSERT
AS
BEGIN

IF MONTH(GETDATE()) BETWEEN 1 AND 8
BEGIN
INSERT INTO ENROLLMENT
SELECT * FROM inserted
END
ELSE
BEGIN
PRINT 'Enrollment closed.'
END

END;

-- 10) Create trigger to Allow only grade change in enrollment (block other updates)

CREATE TRIGGER TR_ALLOW_ONLY_GRADE_UPDATE
ON ENROLLMENT
INSTEAD OF UPDATE
AS
BEGIN

IF UPDATE(Grade)
BEGIN

UPDATE ENROLLMENT
SET Grade = i.Grade
FROM inserted i
WHERE ENROLLMENT.EnrollmentID = i.EnrollmentID

END
ELSE
BEGIN
PRINT 'Only grade update is allowed.'
END

END;

