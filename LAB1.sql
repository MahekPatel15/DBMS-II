--LAB 1(SQL CONCEPTS REVISION)
--PART A

--1.Retrieve all unique departments from the STUDENT table.
SELECT DISTINCT STUDEPARTMENT
FROM STUDENT

--2.Insert a new student record into the STUDENT table. (9, 'Neha Singh', 'neha.singh@univ.edu', '9876543218', 'IT', '2003-09-20', 2021)
INSERT INTO STUDENT VALUES(9, 'Neha Singh', 'neha.singh@univ.edu', '9876543218', 'IT', '2003-09-20', 2021)

SELECT * FROM STUDENT

--3.Change the Email of student 'Raj Patel' to 'raj.p@univ.edu'. (STUDENT table)
UPDATE STUDENT
SET STUEMAIL='raj.p@univ.edu'
WHERE STUNAME='Raj Patel'

SELECT * FROM STUDENT

--4.Add a new column 'CGPA' with datatype DECIMAL(3,2) to the STUDENT table.
ALTER TABLE STUDENT
ADD CGPA DECIMAL(3,2) NULL

--5.Retrieve all courses whose CourseName starts with 'Data'. (COURSE table)
SELECT COURSENAME
FROM COURSE
WHERE COURSENAME LIKE 'Data%'

--6.Retrieve all students whose Name contains 'Shah'. (STUDENT table)
SELECT STUNAME
FROM STUDENT
WHERE STUNAME LIKE '%Shah%'

--7.Display all Faculty Names in UPPERCASE. (FACULTY table)
SELECT UPPER(FACULTYNAME) AS FACULTYNAME_UPPER
FROM FACULTY

--8.Find all faculty who joined after 2015. (FACULTY table)
SELECT FACULTYNAME
FROM FACULTY
WHERE FACULTYJOININGDATE > '2015-12-31'

--9.Find the SQUARE ROOT of Credits for the course 'Database Management Systems'. (COURSE table)
SELECT COURSEID, COURSENAME, COURSECREDITS, SQRT(CAST(COURSECREDITS AS FLOAT)) AS CREDITS_SQRT
FROM COURSE
WHERE COURSENAME = 'Database Management Systems'

--10.Find the Current Date using SQL Server in-built function.
SELECT GETDATE() AS CurrentDateTime, CONVERT(date, GETDATE()) AS CurrentDate

--11.Find the top 3 students who enrolled earliest (by EnrollmentYear).(STUDENT table)
--Retrieves Raj Patel at 3rd position
SELECT TOP 3 *
FROM STUDENT
ORDER BY StuEnrollmentYear

select * from student order by STUENROLLMENTYEAR

Select * from student

--12.Find all enrollments that were made in the year 2022. (ENROLLMENT table)
SELECT *
FROM ENROLLMENT
WHERE YEAR(ENROLLMENTDATE) = 2022

--13.Find the number of courses offered by each department. (COURSE table)
SELECT COURSEDEPARTMENT, COUNT(*) AS TOTALCOURSE
FROM COURSE
GROUP BY COURSEDEPARTMENT


--14.Retrieve the CourseID which has more than 2 enrollments. (ENROLLMENT table)
SELECT COURSEID, COUNT(*) AS ENROLLMENTCOUT
FROM ENROLLMENT
GROUP BY COURSEID
HAVING COUNT(*) > 2

--15.Retrieve all the student name with their enrollment status. (STUDENT & ENROLLMENT table)
SELECT S.STUNAME, E.COURSEID, E.ENROLLMENTSTATUS
FROM STUDENT S
LEFT JOIN 
ENROLLMENT E
ON S.STUDENTID = E.STUDENTID
ORDER BY S.STUDENTID

--16.Select all student names with their enrolled course names. (STUDENT, COURSE, ENROLLMENT table)
SELECT S.STUNAME, C.COURSENAME, E.ENROLLMENTSTATUS
FROM STUDENT S
LEFT JOIN
ENROLLMENT E 
ON S.STUDENTID = E.STUDENTID
LEFT JOIN 
COURSE C 
ON E.COURSEID = C.COURSEID
ORDER BY S.STUDENTID

--17.Create a view called 'ActiveEnrollments' showing only active enrollments with student name and  course name. (STUDENT, COURSE, ENROLLMENT,  table)
CREATE VIEW ActiveEnrollments AS
SELECT E.ENROLLMENTID, S.STUDENTID, S.STUNAME, C.COURSEID, C.COURSENAME, E.ENROLLMENTDATE
FROM ENROLLMENT E
JOIN STUDENT S
ON E.STUDENTID = S.STUDENTID
JOIN COURSE C
ON E.COURSEID = C.COURSEID
WHERE E.ENROLLMENTSTATUS = 'Active'

SELECT * FROM ActiveEnrollments

--18.Retrieve the student’s name who is not enrol in any course using subquery. (STUDENT, ENROLLMENT TABLE)
SELECT STUNAME
FROM STUDENT
WHERE StudentID NOT IN (SELECT DISTINCT STUDENTID FROM ENROLLMENT)

--19.Display course name having second highest credit. (COURSE table)
SELECT COURSENAME, COURSECREDITS
FROM COURSE
WHERE COURSECREDITS = (
  SELECT MAX(COURSECREDITS)
  FROM COURSE
  WHERE COURSECREDITS < (SELECT MAX(COURSECREDITS) FROM COURSE)
)
ORDER BY COURSECREDITS

--PART B
--20.Retrieve all courses along with the total number of students enrolled. (COURSE, ENROLLMENT table)
SELECT C.COURSEID, C.COURSENAME, COUNT(E.ENROLLMENTID) AS StudentCount
FROM COURSE C
LEFT JOIN
ENROLLMENT E 
ON C.COURSEID = E.COURSEID
GROUP BY C.COURSEID, C.COURSENAME
ORDER BY StudentCount DESC


--21.Retrieve the total number of enrollments for each status, showing only statuses that have more than 2 enrollments. (ENROLLMENT table)
SELECT ENROLLMENTSTATUS, COUNT(*) AS CountByStatus
FROM ENROLLMENT
GROUP BY ENROLLMENTSTATUS
HAVING COUNT(*) > 2


--22.Retrieve all courses taught by 'Dr. Sheth' and order them by Credits. (FACULTY, COURSE, COURSE_ASSIGNMENT table)
SELECT CA.COURSEID, C.COURSENAME, C.COURSECREDITS, CA.SEMESTER, CA.YEAR, CA.CLASSROOM
FROM COURSE_ASSIGNMENT CA
JOIN FACULTY F
ON CA.FACULTYID = F.FACULTYID
JOIN COURSE C
ON CA.COURSEID = C.COURSEID
WHERE F.FACULTYNAME = 'Dr. Sheth'
ORDER BY C.COURSECREDITS DESC

--PART C
--23.List all students who are enrolled in more than 3 courses. (STUDENT, ENROLLMENT table)
SELECT S.STUDENTID, S.STUNAME, COUNT(E.ENROLLMENTID) AS EnrolledCourses
FROM STUDENT S
JOIN ENROLLMENT E
ON S.STUDENTID = E.STUDENTID
GROUP BY S.STUDENTID, S.STUNAME
HAVING COUNT(E.ENROLLMENTID) > 3

--24.Find students who have enrolled in both 'CS101' and 'CS201' Using Sub Query. (STUDENT, ENROLLMENT table)
SELECT DISTINCT S.STUDENTID, S.STUNAME
FROM STUDENT S
WHERE EXISTS (SELECT 1 FROM ENROLLMENT E WHERE E.STUDENTID = S.STUDENTID AND E.COURSEID = 'CS101')
  AND EXISTS (SELECT 1 FROM ENROLLMENT E2 WHERE E2.STUDENTID = S.STUDENTID AND E2.COURSEID = 'CS201')

--25.Retrieve department-wise count of faculty members along with their average years of experience (calculate experience from JoiningDate). (Faculty table)	
SELECT FACULTYDEPARTMENT,
       COUNT* AS FacultyCount,
       AVG(DATEDIFF(year, FACULTYJOININGDATE, GETDATE())) AS AvgYearsExperience,
       MIN(DATEDIFF(year, FACULTYJOININGDATE, GETDATE())) AS MinYearsExperience,
       MAX(DATEDIFF(year, FACULTYJOININGDATE, GETDATE())) AS MaxYearsExperience
FROM FACULTY
GROUP BY FACULTYDEPARTMENT