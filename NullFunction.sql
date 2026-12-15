--nullis()
-- if any values is null then it replaved with 0

select fname , salary , isnull(salary,0) as new_salary from Employee;

--coalesce
--it check multiple expresion and if got 1st not null values then return it 
select coalesce(null,null,null,7890);

-- nullif()
-- if both cond are eqla then it return null otherwise it return first expression
select nullif(122,122); --null
select nullif(12,67);


