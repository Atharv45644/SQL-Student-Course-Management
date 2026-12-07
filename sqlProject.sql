CREATE TABLE STUDENT(
	student_id INT PRIMARY KEY,
	student_name VARCHAR(60) NOT NULL,
	age INT CHECK(age>=16),
	city VARCHAR(30),
	email VARCHAR(100) UNIQUE
);
CREATE TABLE Course(
    course_id INT PRIMARY KEY,
    course_name VARCHAR(50) NOT NULL,
    duration_months INT,
    fees INT CHECK(fees > 0)
);
CREATE TABLE ENROLLMENT(
	enrollment_id int PRIMARY KEY,
	student_id INT,
	course_id INT,
	enrollment_date DATE,
	marks INT,
	FOREIGN KEY(student_id) REFERENCES STUDENT(student_id),
	FOREIGN KEY(course_id) REFERENCES Course(course_id)
);
INSERT INTO Student VALUES
(101,'Amit Sharma',20,'Mumbai','amit@gmail.com'),
(102,'Priya Singh',21,'Delhi','priya@gmail.com'),
(103,'Rohan Patil',19,'Pune','rohan@gmail.com'),
(104,'Neha Gupta',22,'Mumbai','neha@gmail.com'),
(105,'Karan Shah',20,'Ahmedabad','karan@gmail.com'),
(106,'Simran Kaur',23,'Delhi','simran@gmail.com'),
(107,'Arjun Mehta',21,'Mumbai','arjun@gmail.com'),
(108,'Pooja Verma',18,'Pune','pooja@gmail.com'); 

INSERT INTO Course VALUES
(1,'Java',6,18000),
(2,'Python',4,15000),
(3,'SQL',2,10000),
(4,'Web Development',6,22000),
(5,'Data Analytics',5,25000);

INSERT INTO Enrollment VALUES
(1001,101,1,'2026-01-10',85),
(1002,101,3,'2026-01-15',78),
(1003,102,2,'2026-02-01',92),
(1004,103,1,'2026-02-10',65),
(1005,103,3,'2026-02-12',72),
(1006,104,4,'2026-03-01',88),
(1007,105,2,'2026-03-10',55),
(1008,106,5,'2026-04-01',95),
(1009,107,1,'2026-04-15',75),
(1010,107,3,'2026-04-16',82),
(1011,108,2,'2026-05-01',48),
(1012,104,3,'2026-05-10',90);

select *from student;
select *from course;
select *from enrollment;

-- BASIC QUERIES
--1
select *from student;
--2
select *from student where city='Mumbai';
--3
select *from student where age BETWEEN 18 AND 21;
--4 
select *from student where student_name LIKE 'P%';
--5
select *from course where fees>15000
--ORDER BY
--6
select *from course order by fees;
--7
select *from student order by age;
--AGGREGATE FUNCTION
--8
select count(*) from student;
--9
select avg(fees) from course;
--10
select max(fees) from course;
--11
select sum(fees) from course;
--GROUP BY
--12
select city,count(101) from student GROUP BY city;
--13
select course_id,count(enrollment_id) from enrollment group by course_id;
--HAVING
--14
select city,count(student_id) from student group by city having count(student_id)>1;
--INNER JOIN
--15
select s.student_name,c.course_name from enrollment e inner join student s on e.student_id=s.student_id inner join course c on e.course_id=c.course_id;
--16
select s.student_name,c.course_name,c.fees,e.enrollment_date,e.marks from enrollment e inner join course c on c.course_id=e.course_id inner join student s on s.student_id=e.student_id; 
--JOIN + WHERE
--17
select s.student_name,c.course_name from enrollment e inner join student s on s.student_id=e.student_id inner join course c on c.course_id=e.course_id where c.course_name='Java';
--18
select c.course_name from enrollment e inner join course c on c.course_id=e.course_id inner join student s on s.student_id=e.student_id where s.student_name LIKE '%Amit%';
--JOIN +GROUP BY
--19
select c.course_name ,count(e.student_id) from enrollment e inner join student s on s.student_id=e.student_id inner join c.course_id=e.course_id group 
--20
select c.course_name ,avg(e.marks) from enrollment e inner join course c on c.course_id=e.course_id group by c.course_name;
--CASE
--21
select s.student_name,c.course_name,e.marks,
CASE 
	WHEN e.marks>80 THEN 'Distinction'
	WHEN e.marks>=60 THEN 'First Class'
	when e.marks>=50 THEN 'Second Class'
	ELSE 'fail'
	END AS grade
FROM enrollment e inner join student s on s.student_id=e.student_id inner join course c on c.course_id=e.course_id ;
--SUBQUERIES
--22
select course_name,fees from course where fees>(select avg(fees) from course)
--23
select s.student_name,e.marks from enrollment e inner join student s on e.student_id=s.student_id where marks>(select avg(marks) from enrollment)
--24
select s.student_name ,c.course_name,e.marks from enrollment e inner join student s on s.student_id=e.student_id inner join course c on c.course_id =e.course_id where marks=(select max(marks) from enrollment);
--UPDATE 
--25
UPDATE student set city='pune' where student_name='Amit Sharma';
--26
UPDATE enrollment set marks=99 where enrollment_id=1010;
--DELETE 
DELETE from enrollment where enrollment_id=1011;
--VEIW
--27
create VIEW  Student_RESULT AS
select 
s.student_name,c.course_name,e.marks
from enrollment e 
inner join student s on s.student_id=e.student_id
inner join course c on c.course_id=e.course_id;

select *from Student_RESULT;
