use LearnSql;

--top

select top 5 * from Employee;

select top 5 * from Employee order by fname desc;

select top 5 * from Employee order by fname asc;

select top 5 * from Employee order by salary asc;

select top 5 * from Employee order by salary desc;

--Example 3: Find the 3 highest-paid employees name and salary

select top 3 fname, salary from Employee order by salary desc;		

--top with percent 
--it will gives the top percent values like 25 percnet means it gives 1/4 of row
--What is the difference between TOP and TOP PERCENT?
--  top alwasy give a fixed value like 2 3 4 it will always returen the fixed row and if table incrrase the e size or deleted some row
--at that time also the it have same result
--but when we do top percent suppose 25 percent it took 1/4 of 1 rows and it change the result when table size is inc or dec

select top 25 percent *  from Employee ; -- it gave you 4 rows 

select top 35 percent * from Employee ; -- it will gives you 6 rows 

--tiles in top
--WITH TIES instructs SQL Server to include any extra rows that have the exact same ORDER BY value as the last row in your TOP result.
--Without WITH TIES, SQL Server stops strictly at the row limit and arbitrarily cuts off rows that share the exact same value at the boundary.

--Example: Employee Table

--Imagine you have 5 employees sorted by salary DESC:

--Name	Salary
--Amit	90,000
--Priya	80,000
--Rahul	70,000
--Sneha	70,000
--Vikram	50,000

--Now compare what happens when you ask for the top 3 highest-paid employees:

--1. Without WITH TIES (Default)

--sql
--SELECT TOP 3 * FROM Employee ORDER BY salary DESC;
--Use code with caution.
--• Result: Returns 3 rows (Amit, Priya, and either Rahul or Sneha).
--• Why: SQL Server stops strictly at 3 rows and leaves out the 4th employee, even though Sneha earns the exact same salary (70,000) as Rahul.

--2. With WITH TIES

--sql
--SELECT TOP 3 WITH TIES * FROM Employee ORDER BY salary DESC;
--Use code with caution.
--• Result: Returns 4 rows (Amit, Priya, Rahul, and Sneha).
--• Why: The 3rd row has a salary of 70,000, so SQL Server checks for any remaining rows tied at 70,000 and includes Sneha too.






