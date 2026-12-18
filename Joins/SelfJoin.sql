----self join

--select * from Customers as c1 inner join Customers as c2 on c1.customer_id = c2.customer_id;


--Find customers who live in the same city.
select c1.customer_name , c2.customer_name, c1.city
from Customers as c1 inner join Customers as c2 on c1.city= c2.city
 and c1.customer_id != c2.customer_id


-- Level 1 — Basic
--[ ] 
--Q1. Display all pairs of customers who live in the same city. Include self-matching records.

select c1.customer_name , c2.customer_name, c1.city
from Customers as c1 inner join Customers as c2 on c1.city= c2.city

--[ ] 
--Q2. Display pairs of customers who live in the same city, excluding customers matched with themselves.
select c1.customer_name , c2.customer_name, c1.city
from Customers as c1 inner join Customers as c2 on c1.city= c2.city
 and c1.customer_id != c2.customer_id

