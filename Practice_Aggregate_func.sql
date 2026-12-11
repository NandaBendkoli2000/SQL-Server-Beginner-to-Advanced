use LearnSql;

--Q1. Display all clm in table
select * from Employee;

--Q2. Display only employee names.
select fname from Employee;

--Q3. Display employee names and salaries.
select fname, salary from Employee;

--Q4. Display employee IDs, names, and departments.
select emp_id,fname,department from Employee;

--Q5. Display only the city column.
select city from Employee;

select salary,department from Employee;

--Q8. Display employee names with the column alias employee_name.
select fname as employee_name from Employee;

--Q9. Display salary with the alias monthly_salary.
select saLary as monthly_salary from Employee;

--Q10. Display all employee details, but write the column names explicitly instead of using
select emp_id , fname , lname, email,job_title, department,salary,hire_date, city from Employee;

------------------------------------------------------------------------------------------------

--Display all unique departments.
select distinct department from Employee;

--Display all unique cities.
select distinct city from Employee;

--Display all unique job titles.
select distinct job_title from Employee;

--Display all unique salaries.
select distinct salary from Employee;

--Display all unique first names.
select distinct fname from Employee;

--Display all unique combinations of fname and lname.
select distinct fname,lname from Employee;

--Display all unique combinations of department and city.
select distinct department, city from Employee;

select distinct city, department from Employee;
--no there is no chnage of row in both query beacuse dept gives as per city uniquess like we have two sales dept in diff two city

--Display all unique combinations of department and job title.
select distinct department,job_title from Employee;

--Display all unique cities with the alias employee_city.
select distinct city as employee_city from Employee;

--Display all unique combinations of department, job title, and salary.
select distinct department, job_title , salary from Employee;

-----------------------------------------------------------------------------------

--Q1	Display all employees who live in Mumbai.
select * from Employee where city = 'Mumbai';

--Q2	Display all employees who work in the Tech department.
select * from Employee where department='Tech';

--Q3	Display all employees whose salary is greater than 90000.
select * from Employee where salary > 90000;

--Q4	Display all employees whose salary is less than 80000.
select * from Employee where salary < 80000;

--Q5	Display all employees whose salary is exactly 95000.
select * from Employee where salary = 95000;

--Q6	Display the first name, last name, and salary of employees whose salary is greater than or equal to 100000.
select fname , lname , salary from Employee where salary >= 100000;

--Q7	Display all employees who do not belong to the Tech department.
select * from Employee where department != 'Tech';

--Q8	Display all employees who were hired after January 1, 2022.
select * from Employee where hire_date > '2022-01-01';

--Q9	Display the first name, department, and hire date of employees hired on or before December 31, 2020.
select fname, department, hire_date from Employee where hire_date <= '2020-12-31'

--Q10	Display all unique job titles of employees whose salary is greater than 85000.
select distinct job_title from Employee where salary > 85000;

--What is the difference between > and >=?
--gretter abd gretter than menans ex >850000 gretter tahn 850000 not 850000 also and >=850000 means 850000 and gretter than 850000 also

--What is the difference between != and <> in SQL Server?
--both are do same thing one != is used in modern dbs and <> its offcial standars 
select * from Employee where department <> 'Tech';


--Can we use WHERE without displaying the filtered column in SELECT? Explain with an example.
--i didnt this question please tell me what exactley it is please
--3. Can we use WHERE without displaying the filtered column in SELECT?
--You didn't understand this question, so I'll explain it from the basics.

--Look at this query:
--SELECT fname, salary
--FROM Employee
--WHERE department = 'Tech';


--Here, we are filtering employees using the department column, but we are not displaying the department column in our output.

--Is this allowed?

--Yes, absolutely!

--Step-by-step execution
--Step 1: FROM — Read the Employee table (example subset)fname	department	salary
--Aarav	Management	180000
--Diya	Tech	120000
--Rohan	Tech	85000
--Priya	Human Resources	95000
--Arjun	Tech	110000


--Step 2: WHERE — Keep only Tech employeesfname	department	salary
--Aarav	Management	180000
--Diya	Tech	120000
--Rohan	Tech	85000
--Priya	Human Resources	95000
--Arjun	Tech	110000


--Step 3: SELECT — Display only the requested columnsfname	salary
--Diya	120000
--Rohan	85000
--Arjun	110000

--The department column was used for filtering but is not displayed in the final result.

--Why does this happen?
--Because SQL's logical execution order is different from its writing order.
--Writing order

--1. SELECT
--2. FROM
--3. WHERE

--Logical execution order

--1. FROM
--2. WHERE
--3. SELECT

--Interview answer: Yes, we can use a column in the WHERE clause without including it in the SELECT statement because WHERE logically filters rows before SELECT determines which columns to display.

--Interestingly, you already demonstrated this concept correctly in your Q10 answer!
--SELECT DISTINCT job_title
--FROM Employee
--WHERE salary > 85000;


--You filtered using salary without displaying it.
----------------------------------------------------------------------------------------------------------------------

--AND, OR, NOT — 10 practice questions


--No.	Question
--Q1	Display all employees who work in the Tech department and live in Bengaluru.
select * from Employee where department='Tech' and city='Bengaluru';

--Q2	Display all employees whose salary is greater than 90000 and who live in Mumbai.
select * from Employee where salary > 90000 and city = 'Mumbai';

--Q3	Display all employees who live in Mumbai or Pune.
select * from Employee where city = 'Mumbai' or city = 'Pune';

--Q4	Display all employees who belong to the Tech or Sales department.
select * from Employee where department = 'Tech' or department = 'Sales';

--Q5	Display all employees who do not belong to the Tech department using the NOT operator.
select * from Employee where not department = 'Tech';

--Q6	Display employees whose salary is greater than or equal to 80000 and less than or equal to 120000.
select * from Employee where salary >= 80000 and salary <= 120000;

--Q7	Display employees who live in Mumbai or Bengaluru and whose salary is greater than 100000.
select * from Employee where ( city = 'Mumbai' or city = 'Bengaluru' )  and salary > 100000;

--Q8	Display employees who belong to neither the Tech nor the Sales department.
select * from Employee where not (department = 'Tech' or department = 'Sales');

--Q9	Display employees who belong to the Tech department and were hired after January 1,2021,
--or belong to the Sales department and earn more than 100000.
select * from Employee where department = 'Tech' and hire_date > '2021-01-01' or department = 'Sales' and salary > 100000;

--Q10	Display unique job titles of employees who live in Mumbai or Pune, earn more than 80000,
--and do not belong to the Management department.
select distinct job_title from Employee where ( city = 'Mumbai' or city = 'Pune' ) and salary > 80000 and not department = 'Management';

--Step 1: Operator Precedence (NOT -> AND -> OR)


--Bonus interview questions
--1. Which operator has higher precedence: AND or OR?
--and has highest priorty
--2. What is the difference between these two queries?
SELECT * FROM Employee WHERE city = 'Mumbai' OR city = 'Pune' AND salary > 90000;

SELECT * FROM Employee WHERE (city = 'Mumbai' OR city = 'Pune') AND salary > 90000;

--here it depeneds on operator precendance like () has more priorty than normal and , or so in 
--so in first query it first calculate city pune and salary should gretter than 90000 and then or with mumbai city

--and in sec query that it first perform () mumbai or pune city then salary with and  

--3. Can we use multiple AND and OR operators in a single WHERE clause?
--yes we can  like this
---------------------------------------------------------------------------------------------------------------------
--order by 

--No.	Practice question
--Q1	Display all employees sorted by salary in ascending order.
select * from Employee order by salary asc;

--Q2	Display all employees sorted by salary in descending order.
select * from Employee order by salary desc;

--Q3	Display all employees sorted alphabetically by first name.
select * from Employee order by fname asc;

--Q4	Display all employees with the most recently hired employees appearing first.
select * from Employee order by hire_date desc;

--Q5	Display all employees with the earliest hired employees appearing first.
select * from Employee order by hire_date asc;

--Q6	Display all employees sorted by department in ascending order and salary in descending order within each department.
select * from Employee order by department asc, salary desc 

--Q7	Display first name, last name, and salary of Tech employees, sorted by highest salary first.
select fname,lname,salary from Employee where department= 'Tech' order by salary desc;

--Q8	Display all unique cities in alphabetical order.
select distinct city from Employee order by city asc;

--Q9	Display first name and salary with the salary alias employee_salary, and sort by that alias in descending order.
select fname, salary as employee_salary from Employee order by employee_salary desc;

--Q10	Display employees who live in Mumbai or Bengaluru and earn more than 80000. 
--Sort them by city in ascending order and then salary in descending order.
select * from Employee where (city = 'Mumbai' or city = 'Bengaluru') and salary > 80000 order by city asc,salary desc;

--What is the default sorting order if we don't specify ASC or DESC?
--by default it is a asc 
--Can we use ORDER BY on a column that is not included in SELECT? Give an example.
--yes we can
select fname from Employee order by salary desc;
--Can we use different sorting directions for multiple columns in a single query?
--yes we can use the asc and desc in same query

--What is the difference between the following two queries?
SELECT * FROM Employee
ORDER BY department ASC, salary DESC;
--here the salary is in desending order and dept in ascending order 
--Design	92000
--Human Resources	95000
--Human Resources	65000
--Management	180000
--Marketing	90000
--Marketing	68000  like this \
--first the dept in asc order then the salary srt according if two or more dept with same name then the salary sorted
--the highest first the lowaesr one

SELECT * FROM Employee
ORDER BY salary DESC, department ASC;

--first salary in desc means highest first then dept as in asc as per the salary 

--5. Where do NULL values appear when sorting in ascending and descending order in SQL Server?
--the null values trated as 0 so if asc they come first
--and for the des it come at last 

------------------------------------------------------------------------------------------------------------------------------
--top
--Q1	Display any 5 employees.
select top  5 * from Employee

--Q2	Display the top 3 highest-paid employees.
select top 3 * from Employee order by salary desc;

--Q3	Display the 3 lowest-paid employees.
select top  3 * from Employee order by salary asc;

--Q4	Display the 5 most recently hired employees.
select top 5 * from Employee order by hire_date desc;

--Q5	Display the 2 earliest hired employees.
select top 2 * from Employee order by hire_date asc;

--Q6	Display the top 3 highest-paid employees from the Tech department.
select top 3 * from Employee where department='Tech' order by salary desc;

--Q7	Display first name, department, and salary of the 2 lowest-paid employees from the Sales department.
select top 2 fname , department , salary  from Employee where department = 'Sales' order by salary asc;

--Q8	Display the top 25 percent of employees based on the highest salary.
select top 25 percent * from Employee order by salary desc;

--Q9	Display the top 3 distinct highest salary values.
select distinct top 3 salary from Employee order by salary desc;

--Q10	Display the top 3 highest-paid employees, including employees whose salary equals the third employee's salary. 
--Use WITH TIES.
SELECT TOP 3 WITH TIES * FROM Employee ORDER BY salary DESC;

--What is the difference between TOP and TOP PERCENT?
--  top alwasy give a fixed value like 2 3 4 it will always returen the fixed row and if table incrrase the e size or deleted some row
--at that time also the it have same result
--but when we do top percent suppose 25 percent it took 1/4 of 1 rows and it change the result when table size is inc or dec

--Is ORDER BY compulsory when using TOP?
--no

--Does TOP 5 without ORDER BY guarantee the same five records every time?
--nope some time what if new values added or deleted in table at taht time may be it varry

--What is the purpose of WITH TIES?
--ties basicalyy it tells or instruct the sql if there is any record or row is same like you order by asc or desc
--and u do top 3 records and the 4th record is also same value either any slected 3 rows then it will goes 4 rows beacuse taht 4th rows 
--has same value this is the purpose

--Can TOP 3 WITH TIES return more than three records? Explain with an example.
--yes it will if any 4th row conatin same row as any of 3 rows tjen it will print more tnat 3  also

--What is the difference between TOP, LIMIT, and FETCH?
--they do same thing to limit the result rows
--but top used in sql server and fetch also
--limit use in mysql so 

----------------------------------------------------------------------------------------------------
--IN and NOT IN — 10 practice questions
--No.	Practice question
--Q1	Display employees who live in Mumbai, Pune, or Bengaluru.
select * from Employee where city in ('Mumbai', 'Pune','Bengaluru');

--Q2	Display employees who belong to Tech, Sales, or Marketing departments.
select * from Employee where department in ('Tech', 'Sales','Marketing');

--Q3	Display employees whose salary is exactly 65000, 95000, or 120000.
select * from Employee where salary in (65000,95000, 120000);

--Q4	Display employees who do not live in Mumbai or Pune.
select * from Employee where city not in ('Mumbai' ,'Pune');

--Q5	Display employees who do not belong to Tech or Management departments.
select * from Employee where department not in ('Management', 'Tech');

--Q6	Display first name, department, and salary of employees who belong to Tech or Sales and earn more than 80000.
select fname, department, salary from Employee where department in ('Sales', 'Tech') and salary > 80000;

--Q7	Display employees who live in Mumbai or Bengaluru but do not belong to Tech or Management.
select * from Employee where city in ('Mumbai' , 'Bengaluru') and department not in ('Tech', 'Management');

--Q8	Display all unique job titles of employees who belong to Tech, Sales, or Marketing.
select distinct job_title from Employee where department in ('Tech','Sales','Marketing');

--Q9	Display the top 3 highest-paid employees who do not live in Mumbai or Pune.
select top 3 * from Employee where city not in ('Mumbai' , 'Pune') order by salary desc;

--Q10	Display first name, city, department, and salary of employees who live in Mumbai,
--Pune, or Bengaluru, do not belong to Management or Sales, and earn more than 80000. Sort by salary in descending order.
select fname , city , department , salary from Employee where city in ('Mumbai','Bengaluru','Pune')
and department not in ('Sales','Management') and salary > 80000 order by salary desc;


--What is the difference between IN and OR?
--they both do same thing

--What is the difference between IN and NOT IN?
--in include and chek all vllaues
--not in not check those values thosse presnet in not in ();

--Can we use numeric values inside IN?
--yes we can 

--Can we use a subquery inside IN?
--yes

--Does the order of values inside IN affect the result?
--ye inside in quere run first

--What happens when we include NULL inside NOT IN?
--dont no

--Are the following two queries logically equivalent?

SELECT *
FROM Employee
WHERE department NOT IN ('Tech', 'Sales');


SELECT *
FROM Employee
WHERE department <> 'Tech'
  AND department <> 'Sales';

  --yes the both are same 

--  Bonus Q6 — What happens when we include NULL inside NOT IN?
--This is a very important SQL interview question. Let's understand it from the basics.
--Step 1: Understand NULL
--NULL represents a missing or unknown value.

--It is not zero, an empty string, or a blank space.

--SQL uses three-valued logic:
--Logical result	Meaning
--TRUE	Condition is satisfied
--FALSE	Condition is not satisfied
--UNKNOWN	Condition cannot be determined

--The WHERE clause only returns rows for which the condition evaluates to TRUE.

--Both FALSE and UNKNOWN are excluded.
--Step 2: Normal NOT IN
--SELECT *
--FROM Employee
--WHERE department NOT IN ('Tech', 'Sales');


--Consider the following illustrative data:
--Employee	Department	Condition result
--Aarav	Tech	FALSE
--Priya	Sales	FALSE
--Rohan	Marketing	TRUE
--Neha	Design	TRUE
--Amit	NULL	UNKNOWN

--Only Rohan and Neha are returned.
--Step 3: Add NULL inside NOT IN
--SELECT *
--FROM Employee
--WHERE department NOT IN ('Tech', 'Sales', NULL);


--SQL logically interprets this condition as:
--WHERE department <> 'Tech'
--  AND department <> 'Sales'
--  AND department <> NULL;


--Now consider an employee from the Marketing department.
--Condition	Result

--| 'Marketing' 
-- 'Tech' | TRUE |
--| 'Marketing'  'Sales' | TRUE |
--| 'Marketing' NULL | UNKNOWN |

--The final condition becomes:

--TRUE AND TRUE AND UNKNOWN

--Final result: UNKNOWN

--Since WHERE only accepts TRUE, the Marketing employee is excluded.
--Step 4: Interactive demonstration
--NOT IN with NULL demonstration
--[x] Include NULL inside NOT IN
--SELECT * FROM Employee

--WHERE department NOT IN ('Tech', 'Sales', NULL);

--Employee	Department	Result	Output
--Aarav	Tech	FALSE	Excluded
--Priya	Sales	FALSE	Excluded
--Rohan	Marketing	UNKNOWN	Excluded
--Neha	Design	UNKNOWN	Excluded
--Vikram	Management	UNKNOWN	Excluded
--Amit	NULL	UNKNOWN	Excluded

--Total returned rows

--0

--No condition evaluates to TRUE, so zero records are returned.
--Try checking and unchecking the NULL option above.
--Step 5: SQL three-valued logic
--This truth table is important for interviews.
--A	B	A AND B	A OR B
--TRUE	TRUE	TRUE	TRUE
--TRUE	FALSE	FALSE	TRUE
--TRUE	UNKNOWN	UNKNOWN	TRUE
--FALSE	TRUE	FALSE	TRUE
--FALSE	FALSE	FALSE	FALSE
--FALSE	UNKNOWN	FALSE	UNKNOWN
--UNKNOWN	TRUE	UNKNOWN	TRUE
--UNKNOWN	FALSE	FALSE	UNKNOWN
--UNKNOWN	UNKNOWN	UNKNOWN	UNKNOWN

--Also:
--Expression	Result
--NOT TRUE	FALSE
--NOT FALSE	TRUE
--NOT UNKNOWN	UNKNOWN

--------------------------------------------------------------------------------------------------

--BETWEEN and NOT BETWEEN
--No.	Practice question
--Q1	Display all employees whose salary is between 60000 and 100000.
select * from Employee where salary between 60000 and 100000

--Q2	Display all employees whose salary is between 80000 and 120000.
select * from Employee where salary between 80000 and 120000;

--Q3	Display all employees whose salary is not between 70000 and 100000.
select * from Employee where salary not between 70000 and 100000;

--Q4	Display all employees hired between January 1, 2020, and December 31, 2022, inclusive.
select * from Employee where hire_date between '2020-01-01' and '2022-12-31'

--Q5	Display all employees who were not hired between January 1, 2021, and December 31, 2023, inclusive.
select * from Employee where hire_date not between '2021-01-01' and '2023-12-31';

--Q6	Display first name, department, and salary of Tech employees whose salary is between 80000 and 150000.
select fname , department , salary from Employee where department = 'Tech' and salary between 80000 and 150000;

--Q7	Display employees who live in Mumbai or Bengaluru and whose salary is not between 70000 and 100000.
select * from Employee where city in ('Mumbai', 'Bengaluru') and salary not between 70000 and 100000;

--Q8	Display unique job titles of employees whose salary is between 80000 and 120000.
select distinct job_title from Employee where salary between 80000 and 120000;

--Q9	Display the top 3 highest-paid employees whose salary is between 60000 and 150000.
select top 3 * from Employee where salary between 60000 and 150000 order by salary desc;

SELECT fname, department, city, salary
FROM Employee
WHERE salary BETWEEN 80000 AND 150000
  AND city IN ('Mumbai', 'Pune', 'Bengaluru')
  AND department NOT IN ('Management', 'Sales')
ORDER BY department ASC, salary DESC;


--Is BETWEEN inclusive or exclusive?
----inclusive

--What is the difference between BETWEEN and NOT BETWEEN?
--between include all value from start to end 
--not between not include those value from start to end  

--Can BETWEEN be used with numeric, date, and string values?
--yes

--What happens if we reverse the boundary values?
select top 3 * from Employee where salary between 150000 and 60000;
-- it will not return any rows beacuse in betwwen irder maters always put small value firts and lasrgest value sec
-- Because no number can be greater than or equal to 150,000 and'
--less than or equal to 80,000 at the same time, the condition is always false.


----------------------------------------------------------------------------------------------------------------------------

--LIKE and NOT LIKE

--Q1	Display employees whose first name starts with A.
select * from Employee where fname like 'A%';

--Q2	Display employees whose first name ends with a.
select * from Employee where fname like '%A';

--Q3	Display employees whose first name contains the letter a anywhere.
select * from Employee where fname like '%A%'

--Q4	Display employees whose last name starts with S.
select * from Employee where lname like 'S%';

--Q5	Display employees whose first name does not start with A.
select * from Employee where fname Not like 'A%';

--Q6	Display employees whose first name contains exactly 5 characters.
select * from Employee where fname like '_____';

--Q7	Display employees whose first name has a as its second character.
select * from Employee where fname like '_a%';

--Q8	Display employees whose first name starts with A, S, or R using square brackets.
select * from Employee where fname like '[ASR]%';

--Q9	Display employees whose job title contains Manager and whose salary is greater than 80000.
select * from Employee where job_title like '%Manager%' and salary > 80000;

--Q10	Display first name, last name, department, and salary of employees whose first name does
--not start with A or S, who belong to Tech or Sales, and whose salary is between 60000 and 150000. Sort by salary descending.
select fname, lname ,department, salary from Employee where fname not like '[AS]%' and department in ('Tech','Sales')
and salary between 60000 and 150000 order by salary desc;

--Bonus interview questions
--1. What is the difference between LIKE and =?
--= it check exact match while like search the pattern 

--2. What is the difference between % and _?
--% wild card match the 0 or more charcater
--_ match the single char

--3. Can % match zero characters?
--yes
--4. What is the difference between 'A%', '%A', and '%A%'?
--start with a ,end with a, and include a anywhere in string

--Bonus Q5 — Is LIKE case-sensitive in SQL Server?
--Your answer was Yes, but that is not always true.

--Case sensitivity in SQL Server depends on something called collation.

--Collation defines rules for comparing and sorting character data, including case sensitivity and accent sensitivity.
--Common collation types
--Abbreviation	Meaning
--CI	Case Insensitive
--CS	Case Sensitive
--AI	Accent Insensitive
--AS	Accent Sensitive

--For example:

--SQL_Latin1_General_CP1_CI_AS

--This means case-insensitive and accent-sensitive.

--SQL_Latin1_General_CP1_CS_AS

--This means case-sensitive and accent-sensitive.
--Interactive case-sensitivity demonstration

--Case insensitiveCase sensitive

--SELECT * FROM Employee

--WHERE fname COLLATE SQL_Latin1_General_CP1_CI_AS LIKE 'A%';

--First name	Matches A%?
--Amit	✓ Included
--amit	✓ Included
--AMIT	✓ Included
--Anjali	✓ Included
--anjali	✓ Included
--Rahul	Excluded
--aakash	✓ Included

--Returned records

--6

--Illustrative employee names, not actual records from your database.
--How to check your SQL Server collation
--Run this query in SSMS:
--SELECT SERVERPROPERTY('Collation') AS ServerCollation;


--To check your current database collation:
--SELECT DATABASEPROPERTYEX(
--    DB_NAME(), 'Collation'
--) AS DatabaseCollation;


--To check the collation of individual columns:
--SELECT COLUMN_NAME, COLLATION_NAME
--FROM INFORMATION_SCHEMA.COLUMNS
--WHERE TABLE_NAME = 'Employee';


--Column-level collation is particularly relevant because it can differ from the database default.

--Professional interview answer: LIKE is not inherently case-sensitive or case-insensitive in SQL Server. Its behavior depends on the applicable collation. A case-insensitive collation treats uppercase and lowercase characters as equivalent, whereas a case-sensitive collation distinguishes them.

--6. What is the difference between LIKE '[AS]%' and LIKE 'AS%'?
--[as] match a or s in string
--as is seqencely match the complete string start with as

--7. How can we search for an actual % or _ character using LIKE?
--using the esacape clause SELECT *
--FROM Employee
--WHERE job_title LIKE '%!%%' ESCAPE '!';

--8. What happens when we use LIKE or NOT LIKE on a NULL value?
--it exclude that i mean not return any thing 

--9. What is the difference between LIKE 'A%' and LIKE 'A_'?
--a% Zero or more characters after A
--Exactly one character after A a_

--10. Which condition is generally more index-friendly and why: LIKE 'A%' or LIKE '%A'?
--like 'A%' beacause it knows the first matched so it jumoed direclty on that this is index frindly btree
 --and %a do a full scan thtas why 
 --------------------------------------------------------------------------------------------------------------

 --10. IS NULL and IS NOT NULL — 10 practice questions

--Q1	Display all employees whose email is NULL.
select * from Employee where email is null;

--Q2	Display all employees whose email is not NULL.
select * from Employee where email is not null;

--Q3	Display employees whose salary is NULL.
select * from Employee where salary is null;

--Q4	Display employees whose department is not NULL.
select * from Employee where department is not null;

--Q5	Display employees whose city or email is NULL.
select * from Employee where city is null or email is null;

--Q6	Display employees whose city and email are both NULL.
select * from Employee where city is null and email is null;

--Q7	Display first name, department, and salary of Tech employees whose salary is not NULL.
select fname , department, salary from Employee  where department = 'Tech' and salary is not null

--Q8	Display employees whose email is NULL and who belong to Tech or Sales.
select * from Employee where email is null and department in ('Tech', 'Sales');

--Q9	Display the top 3 highest-paid employees whose salary and email are both not NULL.
select top 3 * from Employee where salary is not null and email is not null order by salary desc;

--Q10	Display first name, department, city, and salary of employees whose city is NULL 
--or whose city is Mumbai or Pune, whose salary is between 60000 and 150000, and whose email is not NULL. Sort by salary descending.
select fname , department , city , salary from Employee where  ( city is null or  city in ('Mumbai','Pune') ) and salary
between 60000 and 150000 and email is not null order by salary desc;
--Bonus interview questions

--1. What is NULL in SQL?
--basically null is absencense of any values 
--so null is telling teh absence of any value

--2. What is the difference between NULL, zero, an empty string, and a blank space?
--so null means no exact value and 0 '' ' ' this is actaul values 

--3. Why can't we use = NULL instead of IS NULL?
--beacuse = is used to comapres and null in unknown and u cant  comapre unknon with another unknown
--bonus = null alwasys gives u un known 
--but the is null specify the is this box is empty means th value is empty or not like true or false

--4. What is the difference between IS NULL and IS NOT NULL?
--is null  find the row where the value is missing 
-- is not foud the value is exist

--5. What is the result of NULL = NULL?
--unknown 

--6. What is the result of NULL <> NULL?
--unknown 

--7. What happens when we perform arithmetic operations with NULL, such as 100 + NULL?
--resukt is alwasy null

--8. What is the difference between IS NULL and ISNULL() in SQL Server?
--ISNULL(value1, value2) only accepts two inputs. If value1 is NULL, it returns value2.sql

--SELECT ISNULL(bonus, 0) FROM Employee;

--is null not is check only one  that this is null or not 

--9. What is the difference between ISNULL() and COALESCE()?
--ISNULL(value1, value2) only accepts two inputs. If value1 is NULL, it returns value2.sql
--SELECT ISNULL(bonus, 0) FROM Employee;
 
--COALESCE() is a built-in SQL function that returns the first non-NULL value from a list of expressions.
--In simple words, it checks values from left to right and returns the first value that is not NULL.ee;
--SELECT COALESCE(NULL, NULL, 100, 200, 300);
-- op 100

--10. Can a primary key contain NULL? Can a foreign key contain NULL?
--no pk can not but fk can be

--11. Can a UNIQUE constraint contain NULL in SQL Server?
--yes

--12. What is the difference between COUNT(*) and COUNT(column_name) when NULL values exist?
--COUNT(*) counts all rows in a table, regardless of whether they contain NULL values.

--COUNT(column_name) counts only the rows where the specified column contains a not null value.

-----------------------------------------------------------------------------------------------------------
--Aggregation Functions

--Q1	Display the total number of employees.
select count(*) as totalEmp from Employee;

--Q2	Display the number of employees whose email is not NULL using COUNT(). 
select count(email) as email_count from Employee ; 

--Q3	Display the total salary of all employees.
select sum(salary) as total_salary from Employee;

--Q4	Display the average salary of all employees.
select avg(salary) as avgSalary from Employee;

--Q5	Display the highest and lowest salaries in a single query.
select max (salary) as highSalary , min (Salary) as lowSalary from Employee;

--Q6	Display the average salary of employees belonging to the Tech department.
select avg (salary) as avgSalary from Employee where department = 'Tech' ;

--Q7	Display the total salary of employees belonging to Tech or Sales departments.
select sum (salary) as total_Salary from Employee where department in ('Tech' , 'Sales');

--Q8	Display the number of unique departments using COUNT and DISTINCT.
select count(distinct department)  as unique_dept from Employee;

--Q9	Display the number of employees whose salary is NULL using aggregate functions without using WHERE.
select count(*) - count(salary) as null_salary from Employee;

--- COUNT(*) counts all rows, including NULL values.
--- COUNT(salary) counts only not-NULL salary values.
--So, if we subtract the not-NULL count from the total count, we get the number of NULL values.

--Q10	Display the employee count, total salary, average salary, minimum salary, 
--and maximum salary of employees who belong to Tech or Sales and whose salary is
--between 60000 and 150000. Use meaningful aliases for all five output columns.

select count(*) as total_employee, sum(salary) as total_salary, avg(salary) as average_salary , min(Salary) as minimum_salary , max(Salary) as maximum_salary
from Employee where department in ('Tech', 'Sales') and Salary between 60000 and 150000;
 

--1. What are aggregate functions in SQL?
--aggregate used to group the data  like calculate average the data it group all rows 

--2. What is the difference between aggregate functions and scalar functions?
--aggregate function gaves always gropu operations in result 
--select count(fname) from Employee;
--and scaler do single values operations 
 --select fname from Employee;


--3. Do aggregate functions ignore NULL values?
--no it will take those also

--4. What is the difference between COUNT(*), COUNT(1), and COUNT(column_name)?
--1 it gives all count rowes value 
--count(1)
select count(1) as count from Employee;
--5. What is the difference between COUNT(salary) and COUNT(DISTINCT salary)?
--COUNT(*) → Seedha saari rows count karo.
--COUNT(1) → Har row ke liye fixed value 1 maan lo aur un values ko count karo.
--COUNT(salary) → Actual salary values count karo, NULL ko chhodkar.


--6. What happens when SUM(), AVG(), MIN(), and MAX() are applied to an empty result set?
--we got an null except count get 0
select Sum(salary) as salary  from Employee where department = 'Beauty';

--7. What does COUNT(*) return for an empty result set?
--0 

--8. Can we use MIN() and MAX() with strings and dates?
--yes

--9. Can we use multiple aggregate functions in a single SELECT statement?
--yes we can 

--10. Can we directly use aggregate functions inside the WHERE clause?
--no

--11. What is the difference between AVG(salary) and AVG(ISNULL(salary, 0))?
--so avg salary is calculate but no data found it retur null
--but avg(isnull(salary, 0) if no data found the in return 0 instead return null

--12. If the salary column has an INT data type, can AVG(salary) return a decimal value in SQL Server?
--yes we can do this isung  cast salary as decimal(10,2) 

----------------------------------------------------------------------------------------------------------
--group by 

--Q1	Display the total number of employees in each department.
select count(*) as total_emp ,department from Employee group by department;

--Q2	Display the total salary of each department.
select sum(salary) as total_Salary , department from Employee group by department;

--Q3	Display the average salary of each department.
select avg(salary) as average_salary, department from Employee group by department;

--Q4	Display the highest and lowest salaries in each department.
select max(salary) as max_salary , min(salary) as min_salary, department from Employee group by department;

--Q5	Display the total number of employees in each city.
select count(*) as total_emp,city from Employee group by city;

--Q6	Display the employee count in each department, excluding employees whose department is NULL.
select count(*) as emp_count, department from Employee where department is not null group by department;

--Q7	Display the average salary of each department, considering only employees whose salary is greater than 80000.
select avg(salary) as average_Salary , department from Employee where salary > 80000 group by department;

--Q8   Display the number of employees in each combination of department and city.
select count (*) as no_of_emp , department, city from Employee group by city , department;

--Q9	Display the top 3 departments with the highest total salary.
select top 3 department,sum(salary) as total_salary from Employee group by  department order by total_salary desc;

--Q10	Display department, employee count, total salary, average salary, minimum salary, and maximum salary
--for employees who live in Mumbai, Pune, or Bengaluru and whose salary is between 60000 and 150000.
--Group by department and sort by average salary descending. Use meaningful aliases.

select department, count(*) as emp_count, sum(salary) as total_salary, avg(salary) as avg_salary, min(salary) as min_salary,
 max (salary) as max_salary  from Employee where city in ('Mumbai','Pune','Bengaluru') and salary between 60000
 and 150000 group by department order by avg_salary desc;


-- What is GROUP BY in SQL?
--group by baiscalyy used to group the data it wil gives u aggregate functions result in grp

--What is the difference between GROUP BY and ORDER BY?
--//group by used to grp the data result
--order by used to give order like ascending or descending 

--What is the difference between GROUP BY and DISTINCT?
-- distinct used to give unique vales

--Can we use GROUP BY without aggregate functions?
--yes we can 

--Can we group by multiple columns?
--yes we can 

--How does GROUP BY handle NULL values?
-- it will calculate the null vales and group them another liek null - 3 count like that 

--Can we use WHERE and GROUP BY together?
--yes
--Does GROUP BY automatically sort the output?
--no 
--Can we use a SELECT column alias inside GROP BY in SQL Server?
--yes

--1. Why is the following query invalid?
SELECT department, fname, SUM(salary)
FROM Employee
GROUP BY fname;
--//this is invalid because the fname does not doing a group function 
-- you want a select a name depart ment and sum of salary sql can do operation on dept and do sum but which name because tehr is no grp function perfprm on name so
-- it gave an error

--11. What is the difference between the following two queries?
SELECT department, COUNT(*)
FROM Employee
GROUP BY department;


SELECT department, COUNT(department)
FROM Employee
GROUP BY department;

-- the diff is first will calculate and goes and serach and perform operation on all rows and it count null values alos 
-- but in sec it only perform the calacution on dept although bot gave same result it doe not calculate the null values

--12. What is the difference between GROUP BY department and GROUP BY department, city?
--first it calculate by department 
--sec it calculate the dept and city both combine 

----------------------------------------------------------------------------------\\
--having 

--No.	Question
--Q1	Display departments having more than 2 employees.
select count(*) as total_emp, department from Employee group by department having count(*) > 2;

--Q2	Display departments whose total salary is greater than 200000.
select sum(salary) as total_salary , department from Employee group by department having sum(salary) > 200000;

--Q3	Display departments whose average salary is greater than 80000.
select avg(salary) as avg_salary , department from Employee group by department having avg(salary) > 80000;

--Q4	Display cities having at least 2 employees.
select count(city) as total_emp , city from Employee group by city having count(city) >= 2;

--Q5	Display departments whose maximum salary is greater than 100000.
select max(salary) as max_salary , department from Employee group by department having max(salary) > 100000;

--Q6	Display departments whose minimum salary is greater than or equal to 60000 and whose maximum salary is 
--less than or equal to 150000.
select min(salary) as min_salary, max(salary) as max_salary, department from Employee
group by department having min(salary) >= 60000 and  max(salary) <=150000 ;

--Q7	Display departments having more than 2 employees, considering only employees whose salary is greater than 60000.
select count(*) as total_emp, department  from Employee where salary > 60000 group by department having count(*) > 2;

--Q8	Display department and city combinations having at least 2 employees.
select count(*) as emp ,department,city from Employee group by department, city  having count(*) >= 2;

--Q9	Display the top 3 departments with the    highest average salary, considering only departments
--whose total salary is greater than 150000.
select top 3 department, max(salary) highest_salary from Employee group by department having max(salary) > 150000;

SELECT TOP 3 department,
       AVG(salary) AS avg_salary
FROM Employee
GROUP BY department
HAVING SUM(salary) > 150000
ORDER BY avg_salary DESC;

--Q10	Display department, employee count, total salary, average salary, minimum salary, 
--and maximum salary. Consider only employees from Mumbai, Pune, or Bengaluru whose salary is 
--between 60000 and 150000. Display only departments having at least 2 qualifying employees and an
--average salary greater than 80000. Sort by total salary descending.

select department , count(*) as emp_count, sum(salary) total_salary , avg(salary) as avg_salary , min(salary) as min_salary,
max(salary) as max_salary from Employee 
where city in ('Mumbai', 'Pune', 'Bengaluru') and salary between 60000 and 150000 group by department
having avg(salary) >= 2 and avg(salary) > 80000 order by total_salary desc;

SELECT department,
       COUNT(*) AS emp_count,
       SUM(salary) AS total_salary,
       AVG(salary) AS avg_salary,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary
FROM Employee
WHERE city IN ('Mumbai', 'Pune', 'Bengaluru')
  AND salary BETWEEN 60000 AND 150000
GROUP BY department
HAVING COUNT(*) >= 2
   AND AVG(salary) > 80000
ORDER BY total_salary DESC;

----------------------------------------------------------------------------------------------------------------------
--case 


--Q1. Display fname, salary and salary_category.
--- Salary >= 100000 → High Salary
--- Otherwise → Low Salary

select fname, salary,
case
when salary >= 100000 then 'High Salary'
else 'Low Salary'
end as salary_category
 from Employee;

--Q2. Display fname, salary and salary_category.
--- Salary >= 100000 → High
--- Salary >= 60000 and below 100000 → Medium
--- Salary below 60000 → Low
--- Salary is NULL → Unknown
select fname, salary,
case 
when salary >= 100000 then 'High'
when salary >=60000 and salary < 100000 then 'Midium'
when salary < 60000 then 'low'
else 'Unknown'
end as salary_category
from Employee;

--Q3. Display fname, department and department_category.
--- Tech → Technical
--- Sales → Business
--- HR → Human Resources
--- Otherwise → Other
select fname , department,
case 
when department = 'Tech' then 'Technical'
when department = 'Sales' then 'Business'
when department = 'HR' then 'Human Resources'
else 'Other'
end as department_category
from Employee

select * from Employee 

--Q4. Display fname, city and location_category.
--- Mumbai or Pune → Maharashtra
--- Bengaluru → Karnataka
--- Otherwise → Other Location

select fname,city,
case
when city = 'Mumbai' or city = 'Pune' then 'Maharashtra'
when city = 'Bengaluru' then 'Karnataka'
else 'Other Location'
end as location_category 
from Employee;

--Q5. Display fname, email and email_status.
--- Email is NULL → Email Missing
--- Otherwise → Email Available
--Intermediate level
select fname, email,
case
when email is null then 'Email Missing'
else 'Email Available'
end as email_status
from Employee

--Q6. Display fname, salary and a new column called bonus.
--- Salary >= 100000 → 20% of salary
--- Salary >= 60000 and below 100000 → 10% of salary
--- Salary below 60000 → 5% of salary
--- Salary is NULL → NULL
select fname , salary,
case 
when salary >= 100000 then salary * 0.20
when salary >=60000 and salary < 100000 then salary * 0.10
when salary < 60000 then salary * 0.05
else null
end as bonus
from Employee;

--Q7. Display fname, department, salary and employee_category.
--- Tech department and salary >= 100000 → Senior Tech
--- Tech department and salary below 100000 → Junior Tech
--- Sales department → Sales Employee
select fname , department , salary ,
case
when department = 'Tech' and salary >= 100000 then 'Senior Tech'
when department = 'Tech' and salary < 100000  then 'Junir Tech'
when department = 'Sales' then 'Sales Employee'
else 'Employee'
end as employee_category
from Employee

--Q8. Display fname, hire_date and joining_category.
--- Hired before 2020-01-01 → Old Employee
--- Hired between 2020-01-01 and 2023-12-31 → Experienced Employee
--- Hired on or after 2024-01-01 → New Employee
--- Hire date is NULL → Unknown
select fname, hire_date, 
case
when hire_date < '2020-01-01' then 'Old Employee'
when hire_date between '2020-01-01' and '2023-12-31' then 'Experienced Employee'
when hire_date >= '2024-01-01' then 'New Employee'
else 'Unknown'
end as joining_category
from Employee 

--Q9. Display the following information in a single row using CASE and aggregate functions.
--- Total number of employees.
--- Number of employees earning 100000 or more.
--- Number of employees earning below 100000.
--- Number of employees whose salary is NULL.
--Expected output columns:
--total_emp	high_salary_emp	low_salary_emp	unknown_salary_emp
--?	?	?	?
select 
count (*) as total_emp,
sum ( case when salary >= 100000 then 1 else 0 end ) as high_salary_emp,
sum (case  when salary < 100000 then 1 else 0 end) as low_salary_emp,
sum (case when salary is null then 1 else 0 end) as no_salary_emp
from Employee;


--Q10. Display department-wise employee statistics using CASE, GROUP BY and aggregate functions.

--Display the following columns:
--- Department.
--- Total number of employees.
--- Number of employees earning 100000 or more.
--- Number of employees earning below 100000.
--- Average salary.
--Display only departments having at least 2 employees and sort by average salary in descending order.

select  department,
count(*) as total_emp,
sum (case when salary >= 100000 then 1 else 0 end) as high_salary_emp,
sum (case when salary < 100000 then 1 else 0 end)  as lowest_salary_emp,
avg(salary) as average_salary
from Employee group by department having count(*) >= 2 order by average_salary desc;


------------------------------------------------------------------------------------------

--insert update and delete 

--Q1. Insert a new employee with the following details:
--Column	Value
--emp_id	101
--fname	Rohit
--lname	Sharma
--email	rohit@example.com
--job_title	Data Analyst
--department	Tech
--salary	85000
--hire_date	2026-01-15
--city	Mumbai

insert into Employee(fname,lname,email,job_title,department,salary,hire_date,city) values('Rohit','Sharma', 'rohit@gmail.com', 'Data Analyst' ,'Tech', 85000 ,'2026-01-15', 'Mumbai');
select * from Employee

--UPDATE — Q4 to Q7
--Q4. Update the salary of the employee whose emp_id is 101 to 95000.
update Employee set salary = 95000 where emp_id = 101;

--Q5. Increase the salary of all employees belonging to the Tech department by 10%.
update Employee set salary = (salary + salary * 0.10) where department = 'Tech';

--Q6. Update both the city and salary of the employee whose emp_id is 102.
--- City → Mumbai
--- Salary → 75000
update Employee set city = 'Mumbai', salary = 75000 where emp_id = 102;

--Q7. Update employee salaries using CASE in a single UPDATE statement.
--Department	Salary increase
--Tech	15%
--Sales	10%
--HR	5%
--Other departments	No change
update Employee set salary = case 
when department='Tech' then salary * 1.15
when department='Sales' then salary * 1.10
when department='Human Resources' then  salary * 1.05 
else salary
end 



--DELETE — Q8 to Q10
--Q8. Delete the employee whose emp_id is 104.
delete Employee where emp_id = 104

select * from Employee

--Q9. Delete all employees whose salary is below 60000 and whose city is Pune.
delete Employee where salary < 60000 and city = 'Pune';

--Q10. Delete employees who satisfy all the following conditions:
--- Department belongs to Sales or Marketing.
--- Salary is between 60000 and 90000.
--- Hire date is before 2023-01-01.
--- Email is not NULL.

delete Employee where department in('Sales','Marketing') and salary between 60000 and 90000 and hire_date < '2023-01-01'
and email is not null