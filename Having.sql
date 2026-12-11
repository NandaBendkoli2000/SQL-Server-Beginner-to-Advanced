--Having Clause

use LearnSql;

select * from Employee;

--show only department that have more taht 5 employess
select department , count(*) as totalEmployess from Employee group by department having count(*) > 2 

--find departments whose total salary exceed 20000
select department, sum(salary) as totalSalary from Employee group by department having sum(salary) > 100000;










--Requirement: Find departments having at least two employees earning more than 80000.
select department , count(*) as totalDepartment from Employee where salary > 80000 group by department having count(*) >= 2;
