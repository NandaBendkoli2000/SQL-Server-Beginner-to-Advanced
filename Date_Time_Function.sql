-- get date --------------------------------------------------
-- get the current date and current time accorrdin to machine
select getdate();

------------------------------------------------------------------------------------------------------------------------
--current_timestamp
--It works like GETDATE() and returns the datetime data type.
--The syntax difference is that CURRENT_TIMESTAMP does not require parentheses.
select current_timestamp

------------------------------------------------------------------------------------------------------------------------
--sysdatetime()
select sysdatetime()
--GETDATE()2026-12-11 16:17:25.123
--Displays three fractional-second digits

--SYSDATETIME()2026-12-11 16:17:25.1234567
--Supports seven fractional-second digits

------------------------------------------------------------------------------------------------------------------------
--GETUTCDATE() and SYSUTCDATETIME()

--First, what is UTC?
--UTC stands for Coordinated Universal Time. It is a common time reference used worldwide.
--Indian Standard Time (IST) is 5 hours and 30 minutes ahead of UTC.

select getutcdate() as utcDate ,getdate() as india_datetime;

--SYSUTCDATETIME() works similarly to GETUTCDATE() but supports higher fractional-second precision.
select sysutcdatetime() as utcdatetime;

------------------------------------------------------------------------------------------------------------------------
--5. YEAR(), MONTH() and DAY()
--These functions extract individual parts from a date.
--Syntax

select hire_date , year(hire_date) as year , month(hire_date) as month , day(hire_date) as day from Employee;

------------------------------------------------------------------------------------------------------------------------
--6. DATEPART() — Important
--DATEPART() extracts a specific component from a date and returns it as an integer.

--DATEPART(datepart, date)

--There are two arguments.
--Argument	Meaning
--datepart	-- Which component do you want to extract?
--date -- From which date do you want to extract it?

select datepart(quarter, hire_date)as quat_datepart, hire_date from Employee;
-------------------------------
select datepart (weekday, hire_date) as weekDay, hire_date from Employee;
-------------------------------
select hire_date, datepart (dayofyear, hire_date) as dayOfYear from Employee;
--Returns the position of a day within the entire year.
--- January 1 is day 1.
--- January 31 is day 31.
--- February 1 is day 32.
--- December 31 is day 365 or 366 in a leap year.
-------------------------------
 set datefirst 1;
 select @@datefirst

-- SET DATEFIRST tells SQL Server which day should be treated as the beginning of the week in your current session.
--DATEFIRST value	First day of week
--1	Monday
--2	Tuesday
--3	Wednesday
--4	Thursday
--5	Friday
--6	Saturday
--7	Sunday

--------------------------------

--WEEKDAY
--Returns the numerical position of a day within a week.

--It does not mean only working days from Monday to Friday. Saturday and Sunday are also included.
--Example 1: Sunday as the first day
--SET DATEFIRST 7;

--SELECT DATEPART(WEEKDAY, '2026-12-12') AS Weekday;
--Output: 7

select hire_date, datepart(weekday,hire_date) as weekday from Employee;

-----------------------------------------------
--WEEK (Important)
--Returns the week number of a date within a calendar year.

--A year contains approximately 52 weeks because:
--\[
--365\div7=52.14
--\]

--However, SQL Server's regular WEEK numbering can include partial weeks.

--There are two rules you need to understand:
--- January 1 always belongs to week 1.
--- A new week begins whenever the day specified by SET DATEFIRST arrives.
--Example
--SET DATEFIRST 7;

--SELECT DATEPART(WEEK, '2026-01-10') AS Week_Number;

--Output: 2
--How does SQL Server calculate it?
--Look at the January 2026 calendar. January 1 is Thursday.
--January 2026
--Sunday is the first day of the week

select hire_date, datepart(week, hire_date) as week_in_year_as_per_firstdate from Employee;

---------------------------------

--ISO_WEEK (Very important)
--ISO stands for International Organization for Standardization.

--ISO_WEEK provides a standardized system for numbering weeks so that different systems and organizations 
--can use consistent weekly reporting.
--Rules of ISO_WEEK
--ISO weeks always begin on Monday and end on Sunday. The first ISO week is the week containing January 4,
--which is also the week containing the year's first Thursday.

--Changing SET DATEFIRST does not change the ISO_WEEK result

select hire_date , datepart(iso_week,hire_date) as iso_week from Employee;

--===============================================================================================================================

--DATENAME()
--DATENAME() is similar to DATEPART(), but it returns a textual representation instead of an integer.
select *, datename(MONTH,hire_date) as month from Employee
select hire_date, datename(weekday,hire_date) as day from Employee;

--===============================================================================================================================

--DATEADD()
--The DATEADD() function is used to add or subtract a specific time interval from an existing date.

--Suppose an employee joins a company on 15 January 2024 and has a probation period of three months. 
--How will you calculate the probation completion date?

--This is where we use DATEADD().
--Syntax
--DATEADD(datepart, number, date)


--It accepts three arguments.
--Argument	Meaning	Example
--datepart	Which unit of time to add or subtract	MONTH
--number	How many units to add or subtract	3
--date	Original date on which to perform the operation	'2024-01-15'

--Example 1 — Adding months
--SELECT DATEADD(MONTH, 3, '2024-01-15') AS result;


--Dry run:
--Original date2024-01-15

--After adding 1 month2024-02-15

--After adding 2 months2024-03-15

--After adding 3 months2024-04-15


--Output: 2024-04-15 00:00:00.000

--Notice that SQL changes the month while preserving the day whenever possible.