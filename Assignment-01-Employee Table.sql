exec sp_databases;

use LearnSql;

create table Employee (
emp_id int not null primary key identity(101,1),
fname varchar(100) not null ,
lname varchar (100) not null,
email varchar(100) not null unique,
job_title  varchar(100) not null,
department varchar(100) not null,
salary int not null default 30000,
hire_date date default getdate(),
city varchar(100) not null
);


INSERT INTO Employee
(fname, lname, email, job_title, department, city)
VALUES
('Samadhan', 'koli', 'bendkoli@gmail.com',
 'Devops Engineer', 'Tech', 'Nashik');

select * from Employee;

exec sp_help 'Employee';
