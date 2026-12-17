use LearnSql;

-----------------------------------------------------------
--Inner Join

select * from Customers
select * from orders;


select * from Customers inner join orders on Customers.customer_id = orders.customer_id;

select c.customer_name,sum(amount) as total_amount, count(o.order_id) as order_placed from Customers as c inner join orders as o on c.customer_id = o.customer_id
group by c.customer_name


--=====================================================================================

--Q1. Display customer names and the product names they have ordered.
select c.customer_name, o.product_name from Customers as c inner join Orders as o on c.customer_id = o.customer_id;

--Q2. Display customer ID, customer name, city, order ID, product name and order amount.
select c.customer_id, c.customer_name, c.city , o.order_id , o.product_name,o.amount from Customers as c inner join Orders as o 
on c.customer_id = o.customer_id;

--Q3. Display customer names, product names and order amounts for customers who live in Pune.
select c.customer_name, o.product_name, o.amount from Customers as c inner join Orders as o 
on c.customer_id = o.customer_id where city in ('Pune')

--Q4. Display customer names, product names, order amounts and order dates for Delivered orders only.
--JOIN + Filtering
select c.customer_name , o.product_name , o.amount ,o.order_date from Customers as c inner join Orders as o 
on c.customer_id = o.customer_id where o.order_status = 'Delivered';

--Q5. Display customers who are older than 25 years and have placed orders worth more than 10000.
--JOIN + Multiple conditions
select * from Customers as c inner join Orders as o on c.customer_id = o.customer_id where c.age > 25 and o.amount > 10000;

--Q6. Display customer names, product names and order amounts. Arrange the results from highest to lowest order amount.
--JOIN + ORDER BY

select c.customer_name, o.product_name, o.amount from Customers as c inner join Orders as o on c.customer_id = o.customer_id
order by amount desc

--Q7. Display each customer's name and the total number of orders they have placed.
--JOIN + COUNT + GROUP BY
SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM Customers AS c
INNER JOIN Orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

--Q8. Display each customer's name, total order amount, average order amount, highest order amount and lowest order amount.
--JOIN + Aggregate functions
select c.customer_name , sum(o.amount) as total_amount , avg(o.amount) as avg_amount, 
max(o.amount)as hing_amonut, min (o.amount)as low_amonut from Customers as c left join Orders as o 
on c.customer_id = o.customer_id group by c.customer_id, c.customer_name

--[ ] 
--Q9. Display customers who have placed more than one order, along with their total order count.
--JOIN + GROUP BY + HAVING
select c.customer_name ,count(o.order_id) as total_order  from Customers as c inner join Orders as o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name having count(o.order_id) >= 1;

--Q10. Display city-wise total revenue and total number of delivered orders. 
--Include only cities whose delivered revenue exceeds 20000, and arrange the results by total revenue in descending order.
--JOIN + WHERE + GROUP BY + HAVING + ORDER BY

select c.city, sum(o.amount) as total_revenue, count(o.order_id) as total_orders
from Customers as c inner join Orders as o on c.customer_id = o.customer_id
where o.order_status = 'Delivered' group by c.city having sum(o.amount) >= 20000
order by total_revenue desc
