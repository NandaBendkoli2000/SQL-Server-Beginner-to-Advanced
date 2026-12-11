use LearnSql;

select * from Employee;

select
fname,lname,salary,
case 
when salary > 100000 then 'High Earner'
when salary >= 80000 and salary <= 100000 then  'Midium Earner'
else 'Standard Earner'
end as salary_band
from Employee;

select
fname, lname, salary, department,
case 
when department in ('Sales','Management') then salary * 0.10
when department = 'Tech' then salary * 0.12
else salary * 0.05
end as bonus 
from Employee;

--------------------------------------------------------------------------------------------
