create database fp;

use fp;

create table Departments(
DepartmentID int primary key,
DepartmentName varchar(50));

insert into Departments(DepartmentID,DepartmentName)
values(1,'Computer Science'),
(2,'Mathematics'),
(3,'General');

update Departments
set DepartmentName='Other'
where DepartmentID=3;

delete from Departments where DepartmentID=3;

select * from Departments; 

create table Students(
StudentID int  primary key,
FirstName varchar(50),
LastName varchar(50),
Email varchar(50),
BirthDate date,
EnrollmentDate date);

insert into Students(StudentID,FirstName,LastName,Email,BirthDate,EnrollmentDate)
values(1,'Om','Gajjar','omgajjar@gmail.com','2006-09-11','2022-08-01'),
(2,'Kelvin','Badeliya','kelvin@gmail.com','2005-05-15','2021-08-01'),
(3,'Kenil','Patel','kenil@gmail.com','2006-08-13','2020-08-01'),
(4,'Harsh','Patel','harsh@gmail.com','2002-06-15','2023-08-01');

update Students
set LastName='Peshavariya'
where StudentID=1;

delete from Students where StudentID=4;

select * from Students;

create table Courses(
CourseID int primary key,
CourseName varchar(50),
DepartmentID int,
Credits int,
foreign key(DepartmentID) references Departments(DepartmentID));

insert into Courses(CourseID,CourseName,DepartmentID,Credits)
values(101,'Introduction to SQL',1,3),
(102,'Data Analysis',2,4),
(103,'Data Science',1,2),
(104,'AI / ML',2,1),
(105,'Data Structures',1,3);

update Courses
set CourseName='DS'
where CourseID=103;
 
delete from Courses where CourseID=104;

select * from Courses;

create table Instructors(
InstructorID int primary key,
FirstName varchar(50),
LastName varchar(50),
Email varchar(50) unique,
DepartmentID int,
Salary dec(10,2),
foreign key(DepartmentID) references Departments(DepartmentID));

insert into Instructors(InstructorID,FirstName,LastName,Email,DepartmentID,Salary)
values(1,'Alice','Johnson','alice@gmail.com',1,50000),
(2,'Ram','Ahir','ram@gmail.com',2,45000),
(3,'Jay','Patel','jay@gmail.com',2,60000);

update Instructors 
set Salary=64000
where InstructorID=3;

delete from Instructors where InstructorID=3;

select * from Instructors;

create table Enrollments(
EnrollmentID int primary key,
StudentID int,
CourseID int,
EnrollmentDate date,
foreign key(StudentID) references Students(StudentID),
foreign key(CourseID) references Courses(CourseID));

insert into Enrollments(EnrollmentID,StudentID,CourseID,EnrollmentDate)
values(1,1,101,'2022-08-01'),
(2,2,102,'2021-08-01'),
(3,3,103,'2020-08-01');

set sql_safe_updates = 0;
update Enrollments
set CourseID=3
where EnrollmentID=3;

delete from Enrollments where EnrollmentID=4;

select * from Enrollments;

select * from Students
where EnrollmentDate >'2022-01-01';

select * from Courses 
join Departments on Courses.DepartmentID = Departments.DepartmentID
where Departments.DepartmentName= 'Mathematics'
limit 5;

select CourseID, count(StudentID) as Total_Students
from Enrollments
group by CourseID
having count(StudentID) > 1;

select s.StudentID, s.FirstName, s.LastName
from Students s
join Enrollments e1 on s.StudentID = e1.StudentID
join Courses c1 on e1.CourseID = c1.CourseID
join Enrollments e2 on s.StudentID = e2.StudentID
join Courses c2 on e2.CourseID = c2.CourseID
where c1.CourseName = 'Introduction to SQL'
and c2.CourseName = 'Data Structures';

select distinct s.StudentID, s.FirstName, s.LastName
from Students s
join Enrollments e on s.StudentID = e.StudentID
join Courses c on e.CourseID = c.CourseID
where c.CourseName = 'Introduction to SQL'
or c.CourseName = 'Data Structures';

select avg(Credits) as Average_credits 
from Courses;

select max(i.Salary) as Max_Salary
from Instructors i
join Departments d 
on i.DepartmentID = d.DepartmentID
where d.DepartmentName = 'Computer Science';

select d.DepartmentName, count(e.StudentID) as Total_Students
from Departments d
join Courses c on d.DepartmentID = c.DepartmentID
join Enrollments e on c.CourseID = e.CourseID
group by d.DepartmentName;

select s.FirstName, s.LastName, c.CourseName
from Students s
join Enrollments e on s.StudentID = e.StudentID
join Courses c on e.CourseID = c.CourseID;

select s.FirstName, s.LastName, c.CourseName
from Students s
left join Enrollments e on s.StudentID = e.StudentID
left join Courses c on e.CourseID = c.CourseID;

select *from Students
where StudentID in (
    select StudentID from Enrollments
    group by CourseID, StudentID
    having count(*) > 1);

select StudentID, year(EnrollmentDate) as Enrollment_Year
from Students;

select concat(FirstName, ' ', LastName) as FullName
from Instructors;

select CourseID,
count(StudentID) as Students,
sum(count(StudentID)) over(order by CourseID) as Running_Total
from Enrollments
group by CourseID;

select StudentID, FirstName,
case 
    when year(curdate()) - year(EnrollmentDate) > 4 then 'Senior'
    else 'Junior'
end as Status
from Students;
