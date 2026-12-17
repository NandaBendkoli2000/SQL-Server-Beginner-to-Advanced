--cast 

--used to convert one data type in to another one
select cast('100' as int ) + (900);

select emp_id , 'emp' + cast(emp_id as varchar(10)) as emp_code from Employee;

select cast (getdate() as date); --2026-12-15 no time 

select cast (1234.5678 as decimal(10,2));

--Example 7 — What if conversion is impossible?
--SELECT CAST('Hello' AS INT);

--SQL generates a conversion error because 'Hello' cannot be represented as an integer.
--This is the problem that TRY_CAST() solves.

select cast('Hello' as int); --Conversion failed when converting the varchar value 'Hello' to data type int.
--=========================================================================================================================

--try_cast

--it converts data type into another data type but if it got an error then it will return null not throw the errorr
select try_cast('Hello' as int); -- null