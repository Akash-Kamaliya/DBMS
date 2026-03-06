-- 1) Retrieve all unique departments from STUDENT table
SELECT DISTINCT StuDepartment FROM STUDENT;

-- 2) Insert a new student record
INSERT INTO STUDENT VALUES (9, 'Neha Singh', 'neha.singh@univ.edu', '9876543218', 'IT', '2003-09-20', 2021);

-- 3) Update email of student Raj Patel
UPDATE STUDENT
SET StuEmail = 'raj.p@univ.edu'
WHERE StuName = 'Raj Patel';

-- 4) Add new column CGPA
ALTER TABLE STUDENT ADD CGPA DECIMAL(3,2);

-- 5) Courses whose name starts with 'Data'
SELECT * FROM COURSE WHERE CourseName LIKE 'Data%';

-- 6) Students whose name contains 'Shah'
SELECT * FROM STUDENT WHERE StuName LIKE '%Shah%';

-- 7) Display all faculty names in uppercase
SELECT UPPER(FacultyName) FROM FACULTY;

-- 8) Faculty who joined after 2015
SELECT * FROM FACULTY WHERE FacultyJoiningDate > '2015-01-01';

-- 9) Square root of credits for DBMS course
SELECT SQRT(CourseCredits) FROM COURSE WHERE CourseName = 'Database Management Systems';

-- 10) Display current date
SELECT GETDATE();

-- 11) Top 3 earliest enrolled students
SELECT TOP 3 * FROM STUDENT ORDER BY StuEnrollmentYear;

-- 12) Enrollments made in year 2022
SELECT * FROM ENROLLMENT WHERE YEAR(EnrollmentDate) = 2022;

-- 13) Number of courses per department
SELECT CourseDepartment, COUNT(*) FROM COURSE GROUP BY CourseDepartment;

-- 14) CourseID with more than 2 enrollments
SELECT CourseID, COUNT(*) FROM ENROLLMENT GROUP BY CourseID HAVING COUNT(*) > 2;

-- 15) Students with their enrollment status
SELECT S.StuName, E.EnrollmentStatus
FROM STUDENT S
JOIN ENROLLMENT E ON S.StudentID = E.StudentID;

-- 16) Students with enrolled course names
SELECT S.StuName, C.CourseName
FROM STUDENT S
JOIN ENROLLMENT E ON S.StudentID = E.StudentID
JOIN COURSE C ON C.CourseID = E.CourseID;

-- 17) Create view ActiveEnrollments
CREATE VIEW ActiveEnrollments AS
SELECT S.StuName, C.CourseName
FROM STUDENT S
JOIN ENROLLMENT E ON S.StudentID = E.StudentID
JOIN COURSE C ON C.CourseID = E.CourseID
WHERE E.EnrollmentStatus = 'Active';

-- 18) Students not enrolled in any course
SELECT StuName FROM STUDENT
WHERE StudentID NOT IN (SELECT StudentID FROM ENROLLMENT);

-- 19) Course with second highest credits
SELECT CourseName
FROM COURSE
WHERE CourseCredits = (
    SELECT MAX(CourseCredits)
    FROM COURSE
    WHERE CourseCredits < (SELECT MAX(CourseCredits) FROM COURSE)
);

-- Part B ---

-- B1) Courses with total number of students enrolled
SELECT C.CourseID, C.CourseName, COUNT(E.StudentID)
FROM COURSE C
LEFT JOIN ENROLLMENT E ON C.CourseID = E.CourseID
GROUP BY C.CourseID, C.CourseName;

-- B2) Enrollment status count (only > 2)
SELECT EnrollmentStatus, COUNT(*)
FROM ENROLLMENT
GROUP BY EnrollmentStatus
HAVING COUNT(*) > 2;

-- B3) Courses taught by Dr. Sheth ordered by credits
SELECT C.CourseName, C.CourseCredits
FROM COURSE C
JOIN COURSE_ASSIGNMENT CA ON C.CourseID = CA.CourseID
JOIN FACULTY F ON CA.FacultyID = F.FacultyID
WHERE F.FacultyName = 'Dr. Sheth'
ORDER BY C.CourseCredits;

-- Part C ---

-- C1) Students enrolled in more than 3 courses
SELECT S.StuName, COUNT(E.CourseID)
FROM STUDENT S
JOIN ENROLLMENT E ON S.StudentID = E.StudentID
GROUP BY S.StuName
HAVING COUNT(E.CourseID) > 3;

-- C2) Students enrolled in both CS101 and CS201
SELECT StuName
FROM STUDENT
WHERE StudentID IN (SELECT StudentID FROM ENROLLMENT WHERE CourseID = 'CS101')
AND StudentID IN (SELECT StudentID FROM ENROLLMENT WHERE CourseID = 'CS201');

-- C3) Department-wise faculty count and average experience
SELECT FacultyDepartment,
       COUNT(*) AS TotalFaculty,
       AVG(DATEDIFF(YEAR, FacultyJoiningDate, GETDATE())) AS AvgExperience
FROM FACULTY
GROUP BY FacultyDepartment;
