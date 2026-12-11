--Topic #30 — String Functions
--String functions are used to manipulate, modify, extract and clean textual data. As a Data Scientist, you will frequently use these functions during data cleaning and preprocessing.

--We will cover these seven functions:
--Function	Purpose
--LEN()	Counts characters
--CONCAT()	Combines strings
--TRIM()	Removes leading and trailing spaces
--SUBSTRING()	Extracts a portion of a string
--REPLACE()	Replaces text
--UPPER()	Converts text to uppercase
--LOWER()	Converts text to lowercase

--len()
select len(fname)as length, fname from Employee;

--concat()
select concat(fname,' ',lname)as fullName from Employee

---------------------------
--. TRIM()
--Removes spaces from the beginning and end of a string.

--Syntax:
--TRIM(string)

select trim('   Mumbai   ') as cleancity;

--------------------------------
--4. SUBSTRING() — Important
--Extracts a specific portion of a string.

--Syntax:
--SUBSTRING(string, start_position, length)

select substring(fname,1,4) as new_name from Employee


--Expression	Output
--LEFT('Mumbai', 3)	Mum
--RIGHT('Mumbai', 3)	bai

select left(fname,3) as left_name from Employee;

select right(fname,3) as right_name from Employee;

---------------------------------------------------------------------------------------------------------------

--5. REPLACE()
--Replaces all occurrences of specified text with new text.

--Syntax:
--REPLACE(string, old_text, new_text)

--Example:
--SELECT REPLACE('Data Analyst', 'Analyst', 'Scientist')
--AS result;

select replace(fname,'Aarav','Smitha') as newname  from Employee

--6. UPPER()
--Converts all letters into uppercase.
--SELECT fname, UPPER(fname) AS uppercase_name
--FROM Employee;
--fname	uppercase_name
--Rahul	RAHUL
--Priya	PRIYA

select upper(fname) as name from Employee

--7. LOWER()
--Converts all letters into lowercase.
--SELECT email, LOWER(email) AS clean_email
--FROM Employee;

select lower(lname) as lower from Employee

select * from Employee




