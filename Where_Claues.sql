use LearnSql;

select * from Employee;

select * from Employee where salary > 100000;

select * from Employee where department='Tech';

--where with and 

select * from Employee where department ='Tech' and salary > 100000;

--where with or
select * from Employee where city = 'Mumbai' or city = 'Pune';


--where with in 
select * from Employee where city in ('Mumbai','Pune', 'Delhi');

--where with between

select * from Employee where salary between 70000 and 100000;


--where with like

--this will search the string who started from A
select * from Employee where fname like 'A%';

--this will search the string who ended with a 
select * from Employee where fname like '%an';

--this will search the string which contain the an in anywhere 
select * from Employee where fname like '%an%';

-- HUM ans hum ae same it gives same result 
select * from Employee where department like '%HUM%';
select * from Employee where department like '%hum%';

select * from Employee where email like '%gupta%';

-- strat with any of this charcters like  a b c d e f g h i like that 
select * from Employee where fname like '[ABCDEFGHI]%';

-- second charcter should be matched 
--Diya
--Vikram
--Nisha like this
select * from Employee where fname like '_i%';

select * from Employee where fname like '____a%';
--Priya
--Vikram
--Ishaan
--Kavya
--Nisha

