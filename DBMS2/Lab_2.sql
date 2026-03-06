SELECT * FROM STUDENT

--1.	INSERT Procedures: Create stored procedures to insert records into STUDENT tables (SP_INSERT_STUDENT)

GO
CREATE OR ALTER PROCEDURE PR_INSERT_STUDENT_DATA
@StuId              INT ,
@StuName            VARCHAR(100) ,
@StueMail           VARCHAR(100) ,
@StuPhone           VARCHAR(15) ,
@StuDept            VARCHAR(50) ,
@StuDateOfBirth     DATE ,
@StuEnrollment      INT ,
@Cgpa			    DECIMAL(3,2)
AS
BEGIN
	INSERT INTO STUDENT (StudentID, StuName, StuEmail, StuPhone, StuDepartment, StuDateOfBirth, StuEnrollmentYear,CGPA)
	VALUES (@StuId, @StuName, @StueMail, @StuPhone, @StuDept, @StuDateOfBirth, @StuEnrollment, @Cgpa)
END
-------------EXECUTE
EXECUTE PR_INSERT_STUDENT_DATA 10, 'Harsh Parmar', 'harsh@univ.edu', '9876543218', 'CSE', '2005-09-18',	2023 , 9.50
EXECUTE PR_INSERT_STUDENT_DATA 20, 'Om Patel', 'om@univ.edu', '9876543211', 'IT', '2002-08-22',	2022 , 8.50

---------------------
SELECT * FROM COURSE
--2.	INSERT Procedures: Create stored procedures to insert records into COURSE tables (SP_INSERT_COURSE)
GO
CREATE OR ALTER PROCEDURE PR_INSERT_COURSE 
@CourseId             varchar(10),
@CourseName           varchar(100),
@CourseCredits        int,
@CourseDept           varchar(50),
@CourseSem            int
AS
BEGIN
	INSERT INTO COURSE (CourseID, CourseName , CourseCredits , CourseDepartment , CourseSemester)
	VALUES (@CourseId ,@CourseName ,@CourseCredits ,@CourseDept ,@CourseSem)
END
-------------EXECUTE
EXECUTE PR_INSERT_COURSE 'CS330','Computer Networks',4 ,'CSE',	5
EXECUTE PR_INSERT_COURSE 'EC120' ,'Electronic Circuits',3, 'ECE',2
--------------------

SELECT * FROM STUDENT
--3.	UPDATE Procedures: Create stored procedure SP_UPDATE_STUDENT to update Email and Phone in STUDENT table. (Update using studentID)
GO
CREATE OR ALTER PROCEDURE PR_UPDATE_STUDENT
@StuId              INT,
@StudenteMail           VARCHAR(100) ,
@StuPhone           VARCHAR(15) 
AS
BEGIN
	UPDATE STUDENT
	SET StuEmail = @StudenteMail , StuPhone = @StuPhone
	WHERE StudentID = @StuId
END
------------EXECUTE
EXECUTE PR_UPDATE_STUDENT 2 , 'HELLO' , '098576025'
--------------
SELECT * FROM STUDENT
--4.	DELETE Procedures: Create stored procedure SP_DELETE_STUDENT to delete records from STUDENT where Student Name is Om Patel.

GO
CREATE OR ALTER PROCEDURE PR_DELETE_STUDENT
@Stuname            VARCHAR(100) 
AS
BEGIN
	DELETE 
	FROM STUDENT 
	WHERE StuName = @Stuname
END
------------EXECUTE\
EXECUTE PR_DELETE_STUDENT 'Om Patel'
-------------------
SELECT * FROM STUDENT
--5.	SELECT BY PRIMARY KEY: Create stored procedures to select records by primary key (SP_SELECT_STUDENT_BY_ID) from Student table.

GO
CREATE OR ALTER PROCEDURE PR_SELECT_STUDENT_BY_ID
@StuId         INT 
AS
BEGIN
	SELECT *
	FROM STUDENT 
	WHERE StudentID = @StuId
END
-----------------EXECUTE
EXECUTE PR_SELECT_STUDENT_BY_ID 1
----------------------
--6.	Create a stored procedure that shows details of the first 5 students ordered by EnrollmentYear.

GO
CREATE OR ALTER PROCEDURE PR_TOP_N_STUDENT
@NUM           INT
AS 
BEGIN 
	SELECT TOP (@NUM) *
	FROM STUDENT
	ORDER BY StuEnrollmentYear
END
--------------EXECUTE
EXECUTE PR_TOP_N_STUDENT 5
-------------------------


-- Part B

-- 7) Faculty designation wise count
CREATE PROCEDURE SP_FACULTY_DESIGNATION_COUNT
AS
BEGIN
SELECT FacultyDesignation, COUNT(*) AS TotalFaculty
FROM FACULTY
GROUP BY FacultyDesignation
END;


-- 8) Students by department
CREATE PROCEDURE SP_STUDENT_BY_DEPARTMENT
@Dept VARCHAR(50)
AS
BEGIN
SELECT *
FROM STUDENT
WHERE StuDepartment=@Dept
END;


--Part C

-- 9) Department wise max, min, avg credits
CREATE PROCEDURE SP_COURSE_CREDIT_STATS
AS
BEGIN
SELECT CourseDepartment,
MAX(CourseCredits) AS MaxCredit,
MIN(CourseCredits) AS MinCredit,
AVG(CourseCredits) AS AvgCredit
FROM COURSE
GROUP BY CourseDepartment
END;


-- 10) Courses enrolled by student with grade
CREATE PROCEDURE SP_STUDENT_COURSES
@StuID INT
AS
BEGIN
SELECT C.CourseName,E.Grade
FROM ENROLLMENT E
JOIN COURSE C ON C.CourseID=E.CourseID
WHERE E.StudentID=@StuID
END;


