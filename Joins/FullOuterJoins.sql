--Full Outer Joins

select * from Customers;
select * from Orders;

select * from Customers as c full outer join Orders as o on c.customer_id = o.customer_id;

--Level 1 — Basic
--[ ] 
--Q1. Display all customers and all products, including unmatched records from both tables.
--Basic FULL OUTER JOIN
select * 
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id

--[ ] 
--Q2. Display customer IDs, customer names, cities, order IDs, product names and amounts, preserving both tables.
--Multiple columns
select c.customer_id, c.customer_name, c.city, o.order_id, o.product_name, o .amount
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id

--Q3. Display all customers and orders. 
--Replace NULL customer names with 'Unknown Customer' and NULL product names with 'No Order'.
--COALESCE
select coalesce(c.customer_name, 'Unknown Customer') as customer_name, coalesce(o.product_name, 'No Order') as product_name
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id

--Level 2 — Intermediate
--Q4. Find only unmatched records from both tables.
--IS NULL + OR
select *
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id
where c.customer_id is null or o.order_id is null


--[ ] 
--Q5. Find customers without orders using FULL OUTER JOIN.
--Filtering unmatched customers
select *
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id
where o.order_id is null

--[ ] 
--Q6. Find orders without matching customers using FULL OUTER JOIN.
--Filtering unmatched orders
select * 
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id
where c.customer_id is null

--Level 3 — Advanced
--[ ] 
--Q7. Display all records and classify them as 'Matched', 'Customer Without Order' or 'Order Without Customer'.
--CASE WHEN
select * ,
case 
when c.customer_id is not null and o.order_id is not null then 'Matched'
when o.order_id is null then 'Customer without order'
when c.customer_id is null then 'Order without Customer'
end as record_status
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id

--[ ] 
--Q8. Calculate customer-wise total order count and total order amount.
--Include customers without orders and an Unknown Customer group.
--GROUP BY + Aggregate functions
select c.customer_id, coalesce(c.customer_name,'Unknown Customer') as customer_name, 
count(o.order_id) as total_order, 
coalesce(sum(o.amount),0) as total_amount
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name


--[ ] 
--Q9. Calculate the total number of unmatched orders and their total amount.
--COUNT + SUM
select  count(o.order_id)  as ummatechedCount,
sum(o.amount) as total_amount
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id
where c.customer_id is null

--[ ] 
--Q10. Display all customers and all orders, but allow only Delivered orders to match customers.
--Observe what happens to Pending and Cancelled orders.
--Additional ON condition
select * 
from Customers as c full outer join Orders as o on c.customer_id = o.customer_id
and o.order_status = 'Delivered'