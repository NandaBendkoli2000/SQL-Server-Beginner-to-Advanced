--Agggregate function

--count sum avg min max 

select count(*) from Employee;

select count(emp_id) from Employee;

select count (salary) from Employee;

select sum(salary) from Employee;

select avg (salary) from Employee;

select max (salary) from Employee;
 
select min (salary) from Employee;