-- multiple clm joins 
select * from emp;
select * from dept;
select * from location;

select e.fname,d.dept_name,l.city
from emp as e inner join dept as d on e.dept_id = d.dept_id
inner join location as l on d.loc_id = l.loc_id;

--Q1. Display employee names, department names and cities.
select e.fname,d.dept_name,l.city 
from emp as e inner join dept as d on e.dept_id = d.dept_id 
inner join location l on d.loc_id = l.loc_id

--[ ] Q2. Display employee IDs, employee names, department IDs, department names and cities.
select e.emp_id,e.fname,d.dept_id,d.dept_name,l.city
from emp as e inner join dept as d on e.dept_id = d.dept_id
inner join location as l on d.loc_id = l.loc_id;

--[ ] Q3. Display employee names, department names and cities for employees working in Pune.
select e.fname, d.dept_name,l.city
from emp as e inner join dept as d on e.dept_id = d.dept_id
inner join location as l on d.loc_id = l.loc_id
where l.city = 'Pune';

--[ ] Q4. Display employee names and cities for employees belonging to the Tech department.
select e.fname,l.city
from emp as e inner join dept as d on e.dept_id = d.dept_id
inner join location as l on d.loc_id = l.loc_id
where d.dept_name = 'Tech'

--[ ] Q5. Display employee names, department names and cities, excluding the Sales department.
select e.fname,d.dept_name, l.city
from emp as e inner join dept as d on e.dept_id = d.dept_id
inner join location as l on d.loc_id = l.loc_id
where d.dept_name <> 'Sales';

--[ ] Q6. Display employee names, department names and cities for employees working in Pune or Mumbai.
select e.fname,d.dept_name,l.city
from emp as e inner join dept as d on e.dept_id = d.dept_id
inner join location as l on d.loc_id = l.loc_id
where l.city in ('Pune','Mumbai');

--[ ] Q7. Display employee names, department names and cities. Sort by employee name in ascending order.
select e.fname,d.dept_name,l.city
from emp as e inner join dept as d on e.dept_id = d.dept_id
inner join location as l on d.loc_id = l.loc_id
order by e.fname asc

--[ ] Q8. Display all employees with their department names and cities, 
--even if they have no matching department or location.
select e.fname,d.dept_name,l.city
from emp as e left join dept as d on e.dept_id = d.dept_id
left join location as l on d.loc_id = l.loc_id;

--[ ] Q9. Display all departments with their employee names and cities, even if a department has no employees.
select e.fname,d.dept_name,l.city
from emp as e right join dept as d on e.dept_id = d.dept_id
left join location as l on d.loc_id = l.loc_id;

--[ ] Q10. Display all locations with their department names and employee names,
--even if a location has no departments or employees.
select e.fname,d.dept_name,l.city
from emp as e right join dept as d on e.dept_id = d.dept_id
right join location as l on d.loc_id = l.loc_id;
