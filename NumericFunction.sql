--1. ROUND()
--Rounds a number to a specified number of decimal places.

--Syntax:
--ROUND(number, decimal_places)


--Example:
--SELECT ROUND(123.4567, 2) AS result;


--Output: 123.4600 (numerically 123.46)

--Important: The second argument can be positive, zero or negative.
--Expression	Result
--ROUND(123.4567, 2)	123.46
--ROUND(123.4567, 1)	123.5
--ROUND(123.4567, 0)	123
--ROUND(123.4567, -1)	120 120
--ROUND(123.4567, -2)	100 100
---ROUND(123.4567, -3) 000

--Parameter	Nearest multiple of
---1	10
---2	100
---3	1000

select round(127.893456789,2) as r1 -- it wil take 2 digit and baki 0   op is 127.890000000

SELECT ROUND(123.4567, 2) as r2; --123.4600

select round(1234.7897,-1); --1230.0000
select round(1234.686,-4) -- 0.000


---------------------------------------------------------------------
--abs value

select abs(-10) as val  
select abs(8) as val
select abs(-189) as val

-------------------------------------------------------------------
--3. CEILING()
--Rounds a number upward to the nearest integer.
--SELECT CEILING(12.3) AS result;
--Output: 13

select ceiling(12.0) as r1 -- 12
select ceiling(12.1) as r2 -- 13
select ceiling(12.7) --13
select ceiling(-13.8) ---13
select ceiling(-13.1) --13
------------------------------------------------
--4. FLOOR()
--Rounds a number downward to the nearest integer.
--SELECT FLOOR(12.9) AS result;
--Output: 12

select floor(12.1) --12
select floor(13.9) --12
select floor(-12.7);-- -13


---------------------------------------
--sign()

select sign(-90) ---1
select sign(90) --1

----------------------------------------
--9. LOG()
--Returns the natural logarithm (base e) of a number by default.
--SELECT LOG(10);
--Output: 2.302585
select log(10) --2.30258509299405
select log(4,2) 

--SQL Server also supports specifying a base:
--SELECT LOG(8, 2);
--Output: 3, because \(2^3=8\).

----------------------------------------------------
--11. EXP()
--Returns e raised to the specified power, where e is approximately 2.71828.
--SELECT EXP(2);
--Output: 7.389056

select exp(2)
select exp(3)

--Bro, e is a mathematical constant, just like π (Pi).
--- π (Pi) ≈ 3.14159
--- e (Euler's number) ≈ 2.71828
--The value of e is fixed. It is an irrational number, meaning its decimal digits continue forever without repeating.
--1. What is EXP() in SQL?
--The EXP() function returns Euler's number raised to the specified power.

--Formula:
--\[
--EXP(x)=e^x --\]

--Here, e is the fixed base (2.71828), and x is the exponent (power).
--2. How is EXP(2) calculated?
--SELECT EXP(2);
--Step-by-step calculation:
--\[ e^2--\]

--\[
--=2.71828^2
--\]

--\[
--=2.71828\times2.71828
--\]

--\[
--\approx\boxed{7.389056}
--\]

--SQL uses a more precise value of e internally.

------------------------------------------------------------------------

--rand()
--Bro, the RAND() function in SQL Server generates a pseudo-random decimal number between 0 and 1.

--The generated number can be equal to 0 but is always less than 1.
--1. Syntax
--SELECT RAND();

--Possible output:
--0.736492

--If you execute the query again, you may get a different number, such as 0.284615.

select rand()
-----------------------------------------

--13. Modulo operator (%)
--Returns the remainder after division.
--SELECT 17 % 5;

--Output: 2

--Useful for identifying even and odd numbers.
--SELECT *
--FROM Employee
--WHERE emp_id % 2 = 0;

--This returns employees with even employee IDs.

select 12%1; --0
----------------------------------------------------------

select pi();

---------------------------
--NEWID().
select * from Employee orde order by  NEWID()