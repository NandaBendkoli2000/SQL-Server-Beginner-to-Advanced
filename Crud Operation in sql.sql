
--create the table

use LearnSql;

create table students (
student_id int primary key identity(1,1),
name varchar(100) not null,
age int check(age between 18 and 50),
grade int
) ;


select * from students

insert into students values ('Neha',23,4);

--inserting a multiple values
INSERT INTO students (name, age, grade)
VALUES
('Rahul', 21, 4),
('Priya', 22, 5),
('Aman', 19, 3),
('Sneha', 24, 4),
('Rohit', 20, 2),
('Anjali', 23, 5),
('Karan', 25, 3),
('Pooja', 18, 4),
('Vikas', 26, 2),
('Simran', 22, 5);

--**********************************************************************************************************************

--Reading the Tables values

select * from students;

--reading a specific clm
select name , age , grade from students;

--checking existing tables
exec sp_help 'students'

--**********************************************************************************************************************

--Update

update students set age = 34 where student_id = 9;

update students set age = 33,name = 'Alex', grade= 1 where student_id = 6;

--**********************************************************************************************************************


--drop delete 
--drop table students
delete from students where student_id=10;


--**********************************************************************************************************************
--truncate

truncate table students;