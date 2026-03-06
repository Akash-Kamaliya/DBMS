--LAB-6 Trigger (After Trigger)

CREATE TABLE Log
(
LogMessage VARCHAR(100),
LogDate DATETIME
);

--Part A

-- 1) Create trigger for printing appropriate message after student registration.

CREATE TRIGGER TR_STUDENT_INSERT
ON STUDENT
AFTER INSERT
AS
BEGIN
PRINT 'New student registered successfully.'
END;

-- 2) Create trigger for printing appropriate message after faculty deletion.

CREATE TRIGGER TR_FACULTY_DELETE
ON FACULTY
AFTER DELETE
AS
BEGIN
PRINT 'Faculty record deleted successfully.'
END;

-- 3) Create trigger for monitoring all events on course table. (print only appropriate message)

CREATE TRIGGER TR_COURSE_EVENTS
ON COURSE
AFTER INSERT, UPDATE, DELETE
AS
BEGIN

IF EXISTS (SELECT * FROM inserted) AND EXISTS (SELECT * FROM deleted)
PRINT 'Course updated.'

ELSE IF EXISTS (SELECT * FROM inserted)
PRINT 'New course inserted.'

ELSE IF EXISTS (SELECT * FROM deleted)
PRINT 'Course deleted.'

END;

-- 4) Create trigger for logging data on new student registration in Log table.

CREATE TRIGGER TR_STUDENT_LOG
ON STUDENT
AFTER INSERT
AS
BEGIN

INSERT INTO Log
VALUES ('New student registered.', GETDATE())

END;

-- 5) Create trigger for auto-uppercasing faculty names.

CREATE TRIGGER TR_FACULTY_UPPERCASE
ON FACULTY
AFTER INSERT
AS
BEGIN

UPDATE FACULTY
SET FacultyName = UPPER(FacultyName)
WHERE FacultyID IN (SELECT FacultyID FROM inserted)

END;

-- 6) Create trigger for calculating faculty experience (Note: Add required column in faculty table)

ALTER TABLE FACULTY
ADD Experience INT;

CREATE TRIGGER TR_FACULTY_EXPERIENCE
ON FACULTY
AFTER INSERT
AS
BEGIN

UPDATE FACULTY
SET Experience = DATEDIFF(YEAR, FacultyJoiningDate, GETDATE())
WHERE FacultyID IN (SELECT FacultyID FROM inserted)

END;

--Part B

-- 7) Create trigger for auto-stamping enrollment dates.

CREATE TRIGGER TR_ENROLLMENT_DATE
ON ENROLLMENT
AFTER INSERT
AS
BEGIN

UPDATE ENROLLMENT
SET EnrollmentDate = GETDATE()
WHERE EnrollmentID IN (SELECT EnrollmentID FROM inserted)

END;

-- 8) Create trigger for logging data After course assignment - log course and faculty detail.

CREATE TRIGGER TR_ASSIGNMENT_LOG
ON COURSE_ASSIGNMENT
AFTER INSERT
AS
BEGIN

INSERT INTO Log
SELECT 
'Course ' + CourseID + ' assigned to FacultyID ' + CAST(FacultyID AS VARCHAR),
GETDATE()
FROM inserted

END;

--Part C

-- 9) Create trigger for updating student phone and print the old and new phone number.

CREATE TRIGGER TR_STUDENT_PHONE_UPDATE
ON STUDENT
AFTER UPDATE
AS
BEGIN

IF UPDATE(StuPhone)
BEGIN

DECLARE @OldPhone VARCHAR(15)
DECLARE @NewPhone VARCHAR(15)

SELECT @OldPhone = StuPhone FROM deleted
SELECT @NewPhone = StuPhone FROM inserted

PRINT 'Old Phone: ' + @OldPhone
PRINT 'New Phone: ' + @NewPhone

END

END;

-- 10) Create trigger for updating course credit log old and new credits in log table.

CREATE TRIGGER TR_COURSE_CREDIT_LOG
ON COURSE
AFTER UPDATE
AS
BEGIN

IF UPDATE(CourseCredits)
BEGIN

INSERT INTO Log
SELECT
'Credits changed from ' + CAST(d.CourseCredits AS VARCHAR) +
' to ' + CAST(i.CourseCredits AS VARCHAR),
GETDATE()
FROM inserted i
JOIN deleted d ON i.CourseID = d.CourseID

END

END;

