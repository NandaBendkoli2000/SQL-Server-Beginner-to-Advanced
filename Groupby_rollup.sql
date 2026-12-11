--1. What is ROLLUP?
--ROLLUP is an extension of GROUP BY that automatically calculates:
--- Group-wise totals
--- Subtotals
--- Grand total
--It is particularly useful for business reporting, salary analysis, sales analysis and financial reporting.
--2. GROUP BY vs GROUP BY ROLLUP
--Suppose we have the following sample employee data. These are illustrative records, not your actual database records.
--emp_id	department	city	salary
--1	Tech	Mumbai	90,000
--2	Tech	Mumbai	80,000
--3	Tech	Pune	70,000
--4	Sales	Mumbai	60,000
--5	Sales	Pune	50,000
--6	Sales	Pune	40,000

--Normal GROUP BY
--SELECT department, SUM(salary) AS total_salary
--FROM Employee
--GROUP BY department;


--Output:
--department	total_salary
--Tech	240,000
--Sales	150,000

--Normal GROUP BY gives department-wise total salary but doesn't automatically provide the grand total.

--------------------------------------------------------------------------------------------------
--Q1.
--Display department-wise total salary along with the grand total.
select department , sum(salary) as dept_salry from Employee group by rollup (department);

--Q2.
--Display city-wise total number of employees along with the overall employee count.
select city, count(*) as total_Emp from Employee group by rollup (city);

--Q3.
--Display department-wise average salary along with the company's overall average salary.
select department, avg(salary) as avg_Salary from Employee group by rollup(department);

--Q4.
--Display department-wise highest and lowest salary along with the company's overall highest and lowest salary.
select department , max(salary) as highest_salary, min(salary) as lowest_salary from Employee group by rollup (department);

--Q5.
--Display department and city-wise total salary, department subtotals and grand total.
select department , city, sum(salary) as total_salary from Employee group by rollup (department,city);

--Q6.
--Display city and department-wise employee count, city subtotals and grand total.
select coalesce (city , 'Total') as city, coalesce(department, 'Total')as department , count(*) as emp_count from Employee group by rollup (city,department);

--Q7.
--Display department and job_title-wise average salary using ROLLUP.
select coalesce(department, 'Total') as department , coalesce(job_title, 'Total')as job_title ,avg(salary) as avg_Salary from Employee group by rollup (department,job_title);

--Q8.
--Display department-wise employee count and total salary using ROLLUP, considering only employees whose salary is greater than 80000.
select coalesce(department, 'Total') as department , count(*) as emp_count, sum(salary) as total_salary
from Employee  where salary > 80000 group by rollup(department)

--Q9.
--Display department and city-wise employee count, total salary and average salary using ROLLUP.
select coalesce(department, 'All dept Total' ) as department ,coalesce(city,' all city Total') as city, count(*) as total_emp, sum(salary) as total_salary,
avg(salary) as avg_salary from Employee group by rollup(department,city);

--Q10.
--Display department, city and job_title-wise total salary using ROLLUP. Identify all four grouping levels in the output.
select coalesce(department , 'All dept total') as dept, coalesce(city , 'all city total')as city,
coalesce(job_title , 'all job_title total') as job_title, sum(salary) as total_salary from Employee
group by rollup(department,city,job_title)

----------------------------------------------------------------
--cube 

--Q1. Display department-wise total salary and grand total using CUBE.
select department, sum(salary) as total_salary from Employee group by cube (department);

--Q2. Display city-wise employee count and overall employee count using CUBE.
select city , count(*) as emp_count from Employee group by cube (city);

--Q3. Display department and city-wise total salary, department subtotals, city subtotals and grand total.
select department , city , sum(salary) as total_salary from Employee group by cube(department,city)

--Q4. Display department and city-wise average salary using CUBE.
select department , city , avg(salary) as avg_salary from Employee group by cube(department,city);

--Q5. Display department and job_title-wise employee count using CUBE.
select coalesce(department, 'Total') as department , job_title, count(*) as emp_count from Employee group by cube(department,job_title);

--Q6. Display city and department-wise highest and lowest salary using CUBE.
select city, department , max(salary) as highest_salary, min(salary) as lowest_salaey from Employee group by cube (department,city)

--Q7. Display department and city-wise employee count, total salary and average salary using CUBE.
select department , city, count(*) as emp_count, sum(salary) as total_salary , avg(salary ) as avg_Salary from Employee group by cube(department,city);

--Q8. Display department and city-wise total salary using CUBE, considering only employees whose salary is greater than 80000.
select department,city, sum(salary) as total_salary from Employee where salary > 80000 group by cube(department,city);

--Q9. Display department and city-wise employee count using CUBE. Display only those groups whose employee count is at least 2.
select department, city, count(*) as emp_count from Employee group by cube (department,city) having count(*) >=2;

--Q10. Display department, city and job_title-wise employee count, total salary and average salary using CUBE.
select department, city , job_title,count(*) as emp_count, sum(salary) as total_Salary , avg(salary) as avg_salary from Employee group by cube(department,city,job_title);

----------------------------------------------------------

--grouping sets.

--Q1. Display department-wise total salary and city-wise total salary only.
select coalesce(department,'total') as department, coalesce (city , 'total') as city, 
sum(salary) as total_salry from Employee group by grouping sets ((department),(city));

--Q2. Display department-wise employee count along with the grand total.
select coalesce (department, 'total') as department, count(*) as emp_count from Employee group by grouping sets ((department), ());

--Q3. Display department and city combination-wise total salary along with the grand total. Do not display individual department or city subtotals.
select coalesce(department, 'Total') as department , coalesce(city, 'total')as city, sum(salary) as total_Salary from Employee group by grouping sets ( (department,city), ());

--Q4. Display department-wise, city-wise and job_title-wise average salary separately.
select coalesce(department, 'Total') as department ,
coalesce(city, 'total')as city, coalesce(job_title, 'total')as job_title , avg(salary) as avg_salary 
from Employee group by grouping sets ((department),(city),(job_title))

--Q5. Display department-city combination-wise employee count and department-wise employee count only.
select coalesce(department, 'Total') as department , coalesce(city, 'total')as city, count(*) as emp_count  from Employee 
group by grouping sets ((department,city), (department));

--Q6. Display department-wise, city-wise and overall highest and lowest salary.
select coalesce(department, 'Total') as department , coalesce(city, 'total')as city, max(salary) as highest_salary ,
min(salary) as lowest_salary from Employee group by grouping sets ((department),(city),());

--Q7. Display the following grouping combinations with employee count and total salary:
--- Department and city
--- Department and job_title
--- Grand total
select coalesce(department, 'Total') as department , coalesce(city, 'total')as city ,coalesce(job_title, 'total')as job_title,
count(*) as emp_count , sum(salary) as total_Salary from Employee group by grouping sets ((department,city),(department,job_title),())


--Q8. Display department-wise and city-wise total salary, considering only employees whose salary is greater than 80000.
select coalesce(department, 'Total') as department , coalesce(city, 'total')as city , sum(salary) as total_salary from Employee 
where salary > 80000 group by grouping sets ((department),(city));

--Q9. Display department-wise and city-wise employee count. Include only groups having at least two employees.
select coalesce(department, 'Total') as department , coalesce(city, 'total')as city, count(*) as emp_conut from Employee
group by grouping sets ((department),(city)) having count(*)>=2;

--Q10. Using only GROUPING SETS, reproduce the exact grouping combinations generated by CUBE(department, city, job_title).
--Display employee count, total salary and average salary.
select coalesce(department, 'Total') as department , coalesce(city, 'total')as city,coalesce(job_title, 'total')as job_title,
count(*) as emp_count , sum(salary) as total_salary, avg(salary) as avg_Salary from Employee
group by grouping sets(  
    (department, city, job_title),
    (department, city),
    (department, job_title),
    (city, job_title),
    (department),
    (city),
    (job_title),
    ());


    ---------------------------------------------------------------------

-- Topic 28 — GROUPING() Function

--1. Why do we need GROUPING()?
--Ab tak tum apni queries mein repeatedly COALESCE() use kar rahi thi.
--COALESCE(department, 'Total')

--Lekin is approach mein ek problem hai.

--SQL mein grouping ke output mein do types ke NULL ho sakte hain:
--- Actual NULL: Original table mein value missing hai.
--- Generated NULL: ROLLUP, CUBE ya GROUPING SETS ne summary row ke liye generate kiya hai.
--COALESCE() dono ke beech difference identify nahi kar sakta. Isi problem ko GROUPING() solve karta hai.

SELECT
    CASE
        WHEN GROUPING(department) = 1
            THEN 'Grand Total'
        WHEN department IS NULL
            THEN 'Unknown Department'
        ELSE department
    END AS department,
    SUM(salary) AS total_salary
FROM Employee
GROUP BY ROLLUP(department);

--Q1. Display department-wise total salary and grand total using ROLLUP. Also display GROUPING(department).
select department, sum(salary) as total_salary , grouping (department) as grouping_status from Employee group by rollup (department);

--Q2. Display city-wise employee count and overall employee count using CUBE. Also display GROUPING(city).
select city , count(*) as emp_count, grouping(city) as grpouping_status from Employee group by cube(city);

--Q3. Display department and city-wise total salary using ROLLUP. Display the grouping status of both columns.
select department ,city, sum(salary) as total_salary , 
grouping(city) as city_status, grouping(department) as dept_status from Employee group by rollup (department,city);

--Q4. Display department and city-wise average salary using CUBE. Display the grouping status of both columns.
select department , city , avg(salary) as avg_salary , grouping(department) as status, 
grouping(city) as status from Employee group by cube(department,city);

--Q5. Display department-wise total salary using ROLLUP. Using CASE WHEN and GROUPING(), 
--replace the generated NULL with 'Grand Total' and actual NULL with 'Unknown Department'.
select department, sum(salary) as total_Salary,
case
when grouping(department) =1 then 'Grand Total'
when department is null then 'Unknown dept'
else department
end as department_Name
from Employee
group by rollup (department);

--Q6. Display city-wise employee count using ROLLUP. Replace the generated NULL with 'All Cities' and
--actual NULL with 'Unknown City'.
select city ,count(*) as emp_count,
case 
when grouping(city) = 1 then 'All cities'
when city is null then 'Unknown city'
else city
end as city_name
from Employee 
group by rollup(city)

--Q7. Display department and city-wise total salary using CUBE. Use GROUPING() and CASE WHEN to label 
--aggregated department and city values as 'All Departments' and 'All Cities' respectively. Label actual NULL values as unknown.
select department , city , sum(salary)as total_salary,
case 
when grouping(department) =1 then 'All Departments'
when department is null then 'Unknown'
else department
end as departments_name,
case 
when grouping(city) =1 then 'All cities'
when city is null then 'Unknown'
else city
end as city_name
from Employee
group by cube(department,city);


--Q8. Display only the grand total salary using ROLLUP and GROUPING() with HAVING.
select salary , sum(salary) as total_salary from Employee group by rollup(salary) having grouping(salary) =1;

--Q9. Display department-wise employee count using ROLLUP, but exclude the grand total using GROUPING().
select department, count(*) as emp_count from Employee group by rollup(department) having grouping(department)=0

--Q10. Display department, city and job_title-wise total salary using CUBE. Display the grouping status of all three columns.
select department, city, job_title,
       sum(salary) as total_salary,
       grouping(department) as dept_status,
       grouping(city) as city_status,
       grouping(job_title) as job_status
from Employee
group by cube(department, city, job_title);

----------------------------------------------------------------

--grouping_id

--Q1 — Easy
--Display department-wise total salary along with the grand total using ROLLUP.

--Display:
--- department
--- total_salary
--- grouping_id

select department , sum(salary), grouping_id(department) as gpid from Employee group by rollup(department);

--Q2 — Easy
--Display department and city-wise employee counts using ROLLUP.
--Use GROUPING_ID(department, city) to identify the detailed groups, department subtotals and grand total.
select department , city , count(*) as emp_count, grouping_id(department,city) as gpid from Employee group by rollup(department,city);

--Q3 — Medium
--Display department and city-wise average salary using CUBE.
--Include GROUPING_ID(department, city) to identify all four types of grouping.
select department , city, avg(salary) as avg_Salary, grouping_id(department,city)as gp_id from Employee group by cube(department,city)

--Q4 — Medium
--Display the following using GROUPING SETS:
--- Department-wise maximum salary.
--- City-wise maximum salary.
--- Overall maximum salary.
--Include GROUPING_ID(department, city) 
--and use CASE WHEN with it to create a column named grouping_type containing appropriate labels.
select department, city , max(Salary) as highest_salary,  grouping_id(department,city) as gp_id,
case when grouping_id(department,city)= 1 then 'department wise'
when grouping_id(department,city)= 2 then 'city wise'
when grouping_id(department,city)= 3 then 'Grand Total'
else 'Unknown'
end as grouping_type
from Employee
group by grouping sets ((department),(city),());

--Q5 — Challenging
--Calculate total salary using CUBE on three columns:
--department, city, job_title
--Use GROUPING_ID(department, city, job_title) and display only:
--- Department-wise subtotal.
--- City-wise subtotal.
--- Grand total.
--Filter the results using HAVING with GROUPING_ID().
select department,city, job_title, sum(salary) as total_salary, grouping_id(department,city,job_title) as gp_id
from Employee
group by cube(department,city,job_title);







 



