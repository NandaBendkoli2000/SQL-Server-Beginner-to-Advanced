--Sub-queries

use LearnSql;
---------------------------------------------------------------------------------
--What is a subquery?
--A subquery is a query written inside another SQL query.

--It is also known as an inner query or nested query.

--The query containing the subquery is called the outer query or main query.
--Basic syntax
--SELECT column_name
--FROM table_name
--WHERE column_name operator
--(
--    SELECT column_name
--    FROM table_name
--);



--Why do we need subqueries?
--Suppose your manager asks you:

--Display all employees whose salary is greater than the average salary of all employees.

----------------------------------------------------------------------------------------------------
select * from Employee order by salary desc;

select  fname,department, max(salary) as highest_salary from Employee group by fname, department order by highest_salary desc;

--Q1. Display all employees whose salary is greater than the average salary of all employees.
select * from Employee where salary > (select avg(salary) from Employee);

select avg(salary) as avg_salary, department from Employee group by department;

--Q2. Display all employees whose salary is less than the average salary of all employees.
select * from Employee where salary < (select avg(salary) from Employee);

--Q3. Display the employee or employees earning the highest salary using a subquery.
select * from Employee where salary = (select max(salary) from Employee);

--Q4. Display the employee or employees earning the lowest salary using a subquery.
select * from Employee	where salary = (select min(salary) from Employee);

--Q5. Display all employees whose salary is greater than the average salary of the Tech department.
select * from Employee where salary > ( select avg(salary) from Employee where department = 'Tech');


------------------------------------------------------------------------------------------------
--Single-row subquery

--Q1. Display all employees whose salary is greater than the minimum salary of the Employee table.
select * from Employee where salary > (select min(salary) from Employee);

--Q2. Display all employees whose salary is less than the maximum salary of the Tech department.
select * from Employee where salary < (select max(salary) from Employee);

--Q3. Display all employees whose salary is greater than the salary of the employee whose emp_id is 101.
select * from Employee where salary > (select salary from Employee where emp_id=101);

--Q4. Display all employees who belong to the same department as the employee whose emp_id is 101.
select * from Employee where department = (select department from Employee where emp_id=101);

--Q5. Display all employees who live in the same city as the employee whose emp_id is 101.
select * from Employee where city = (select city from Employee where emp_id = 101);

----------------------------------------------

--multiple row subqueries

--Practice — Multiple-row subqueries (IN and NOT IN)
--Use your existing Employee table.

--Q1. Display all employees who live in cities where Tech department employees live.
select * from Employee where city in (select city from Employee where department = 'Tech');

--Q2. Display all employees who belong to departments that have employees living in Mumbai.
select * from Employee where department in (select department from Employee where city = 'Mumbai')


--Q3. Display all employees whose salary matches any salary earned by Sales department employees.
select * from Employee where salary in (select salary from Employee where department = 'Sales')

--Q4. Display all employees who do not live in any city where Tech department employees live.
select * from Employee where city not in (select city from Employee where department = 'Tech');

--Q5. Display all employees who belong to departments whose average salary is greater than 80000.
select * from Employee where department in (select  department from Employee group by department having avg(salary) > 80000)

--Q6. Display all employees who belong to departments having at least two employees.
select *  from Employee where department in ( select department from Employee group by department having count(*) >=2);

----------------------------------------------------------------------------------------
--any and all 

SELECT *
FROM Employee
WHERE salary > any (
    SELECT salary
    FROM Employee
    WHERE department = 'Tech'
);

--Q1. Display all employees whose salary is greater than at least one Tech department employee's salary.
select * from Employee where salary >  any (select salary from Employee where department = 'Tech')

--Q2. Display all employees whose salary is less than at least one Sales department employee's salary.
select * from Employee where salary < any ( select salary from Employee where department = 'Sales')

--Q3. Display all employees whose salary is greater than every Tech department employee's salary.
select * from Employee where salary > all (select salary from Employee where department = 'Tech');

--Q4. Display all employees whose salary is less than every Sales department employee's salary.
select * from Employee where salary < all (select salary from Employee where department = 'Sales');

--Q5. Display all employees whose salary matches any salary earned by Tech department employees, using ANY instead of IN.
select * from Employee where salary = any (select salary from Employee where department = 'Tech');

--Q6. Display all employees whose salary does not match any salary earned by Sales department employees, using ALL instead of NOT IN.
select * from Employee where salary != all (select salary from Employee where department = 'Sales' );

--Q7. Display only Tech department employees whose salary is greater than at least one Sales department employee's salary.
select * from Employee where department ='Tech' and salary > any (select salary from Employee where department ='Sales');

select * from Employee where department='Tech'
--Q8. Display only Sales department employees whose salary is greater than every Tech department employee's salary.
select * from Employee where department = 'Sales ' and salary > all (select salary from Employee where department= 'Tech')

--Q9. Display all employees whose salary is greater than at least one department's average salary.
select * from Employee where salary > any (select avg(salary) from Employee group by department);

--Q10. Display all employees whose salary is greater than every department's average salary.
select * from Employee where salary > all (select avg(salary) from Employee group by department);

-----------------------------------------------------------------
--multiple clm

--Q1. Display departments and their average salaries where the average salary is greater than 80000.
select department, avg(salary) as avg_salary from Employee group by department having avg(salary) > 80000;

--Q1. Display departments and their average salaries where the average salary is greater than 80000. without  using having
select department, avg_salary from (select department, avg(salary) as avg_salary from Employee group by department )
as d where avg_salary > 80000;

--Q2. Display departments and their total employee counts where the employee count is at least 2.
select department, total_count from (select department, count(*) as total_count from Employee group by department) as d where total_count >= 2;

--Q3. Display departments and their total salaries where the total salary is greater than 150000.
select department, total_salary from (select department, sum(salary) as total_salary from Employee group by department) as d where total_salary > 150000;
--Q4. Display the following columns:
--- department
--- total_emp
--- avg_salary
--- max_salary
--- min_salary
--Return only departments whose average salary is greater than 60000 and employee count is at least 2.
select department,total_emp,avg_salary,max_salary,min_salary 
from 
(select department , 
count(*) as total_emp, avg(salary) as avg_salary, max(salary) as max_salary , min(salary) as min_salary
from Employee group by department ) as d
where avg_salary > 60000 and total_emp >=2;

--Q5. Display the top 3 departments based on their average salary in descending order using a derived table.

select top 3 department, avg(salary) as avg_salary from Employee group by department order by avg_salary desc;

select top 3 department, avg_salary
from (
    select department, avg(salary) as avg_salary
    from Employee
    group by department
) as d
order by avg_salary desc;

----------------------------------------------------
--subquery with select 

--Q1. Display each employee's fname, salary and the overall average salary of the company.
select fname,salary, (select avg(salary) from Employee) as avg_salary from Employee;

--Q2. Display each employee's fname, salary and the highest salary in the company.
select fname, salary , (select max(salary)  from Employee) as max_salary from Employee;

--Q3. Display each employee's fname, department and the total number of employees in the company.
select fname , department , (select count(*) from Employee) as total_emp from Employee;

--Q4. Display each employee's fname, salary and the average salary of the Tech department.
select fname, salary , (select avg(salary) from Employee where department = 'Tech') as avg_salary from Employee;

--Q5. Display each employee's fname, salary and the difference between their salary and the overall average salary.
select fname,salary ,salary-(select avg(salary) from Employee) as diff_salary from Employee

--Q6. Display each employee's fname, salary and the difference between the company's maximum salary and their salary.
select fname,salary, (select max(salary) from Employee) - salary as diff_salary from Employee

--Q7. Display each employee's fname, salary, overall average salary, maximum salary and minimum salary.
select fname, salary ,
(select max(salary) from Employee) as max_salary, 
(select min(salary) from Employee) as min_salary,
(select avg(salary) from Employee) as avg_salary
from Employee;

--Q8. Display only Tech department employees with their fname, salary and the overall average salary of the entire company.
select fname,salary ,(select avg(salary) from Employee) as avg_Salary_tech from Employee where department = 'Tech'

--Q9. Display each employee's fname, salary and their salary as a percentage of the company's total salary expense.
select fname,salary,salary * 100.0 / (select sum(salary) from Employee) as expense from Employee;

--Q10. Display each employee's fname, salary, overall average salary and a salary_category using CASE WHEN:
--- Above Average
--- Below Average
--- Equal to Average

select fname, salary,
       (select avg(salary) from Employee) as avg_salary,
       case
           when salary > (select avg(salary) from Employee)
               then 'Above Average'
           when salary < (select avg(salary) from Employee)
               then 'Below Average'
           when salary = (select avg(salary) from Employee)
               then 'Equal to Average'
           else 'Unknown'
       end as salary_category
from Employee;

------------------------------------------------------------------------------------------

