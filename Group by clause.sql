--group by clause 

use LearnSql;

select * from Employee;

select department, sum(salary) from Employee group by department; 

select city, count(*) as totalEmp from Employee group by city;

--calculate how many employee belongs to each dept
select department,count(*) as totalEmp from Employee group by department;

--calcluate total salry of each dept
select department , sum(salary) as total_salary from Employee group by department;

--calculate average salary if each dept we will understand this later
select department , avg(cast(salary as decimal(12,2))) as avg_salary from Employee group by department;

--calculate the max salary of departmnet
select department , max(salary) as highest_salary from Employee group by department;

--calcilate the min salary of department
select department , min(salary) as lowest_salary from Employee group by department


------------------------- exercises ------------------------------------

-- 1. Count how many employees live in each city.
select city , count(*) as totalEmpInCity from Employee group by city;

--2.Find the total salary paid in each city
select city , sum(salary) as totalSalaryInEachCity from Employee group by city;

--Find the average salary of each department.
select department , avg(salary) as avgSalary from Employee group by department;

--Count employees in each department whose salary exceeds 90000.
select department ,count(*) as empSalary from Employee where salary >90000 group by department;

select department , count(*) as totoalDept from Employee group by department;

select department , sum(salary) as totlaSalary from Employee group by department having sum(salary) > 200000;