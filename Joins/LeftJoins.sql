use LearnSql

select * from Customers
select * from Orders;

select * from Customers as c left join Orders as o 
on c.customer_id = o.customer_id

--Q1. Basic LEFT JOIN
--Display all customer names and the product names they have ordered. Include customers who have never placed an order.
--LEFT JOIN
select c.customer_name, o.product_name from Customers as c left join Orders as o on c.customer_id = o.customer_id

--Q2. Selecting multiple columns
--Display customer ID, customer name, city, order ID, product name, order amount and order status for all customers,
--including those without orders.
--LEFT JOIN + SELECT
select c.customer_id,c.customer_name,c.city,o.order_id,o.product_name, o.amount, o.order_status
from Customers as c left join Orders as o on c.customer_id = o.customer_id

--Q3. Customers without orders
--Display customer ID, customer name and city of customers who have never placed any orders.
--LEFT JOIN + IS NULL
select c.customer_id , c.customer_name, c.city from Customers as c  left join Orders as o on c.customer_id = o.customer_id
where o.order_id is null

--Q4. Filtering customers
--Display all customers who live in Pune, along with their product names and order amounts. 
--Include Pune customers who have never placed an order.
--LEFT JOIN + WHERE
select c.customer_name,o.product_name,o.amount
from Customers as c left join Orders as o on c.customer_id = o.customer_id
where c.city in ('Pune') 


--Q5. Sorting results
--Display all customer names, product names and order amounts. 
--Arrange the results from highest to lowest order amount, including customers without orders.
--LEFT JOIN + ORDER BY
select c.customer_name, o.product_name, o.amount
from Customers as c left join Orders as o  on c.customer_id = o.customer_id
order by o.amount desc

--Q6. Counting orders
--Display each customer's name and total number of orders placed. Customers without orders should have an order count of 0.
--LEFT JOIN + COUNT + GROUP BY
select  c.customer_name,  count(o.order_id) as total_order
from Customers as c left join Orders as o on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name;

--Q7. Total order amount
--Display each customer's name and total order amount. Display 0 instead of NULL for customers who have never placed an order.
--LEFT JOIN + SUM + COALESCE + GROUP BY
select c.customer_name,coalesce(sum(o.amount),0) as order_amount from Customers as c left join Orders as o on c.customer_id = o.customer_id
group by c.customer_id, c.customer_name 

--Q8. Filtering aggregated results
--Display customer names and total order counts for customers who have placed at most one order. Include customers with zero orders.
--LEFT JOIN + COUNT + GROUP BY + HAVING
select c.customer_name, count(o.order_id) as total_order 
from Customers as c left join Orders as o on c.customer_id = o.customer_id 
group by c.customer_id , c.customer_name 
having count(o.order_id) <= 1


--Q9. Filtering inside JOIN
--Display all customer names, product names and order amounts for Delivered orders only.
--Include every customer, even those who have no Delivered orders.
--LEFT JOIN + ON + Filtering
select c.customer_name, o.product_name,o.amount
from Customers as c left join Orders as o on c.customer_id = o.customer_id
and o.order_status = 'Delivered' 

--Q10. City-wise analysis
--Display city-wise total number of unique customers, total number of orders and total revenue. 
--Include cities without orders, display zero for missing revenue, and arrange results by total revenue in descending order.
--LEFT JOIN + COUNT DISTINCT + SUM + COALESCE + GROUP BY + ORDER BY

select c.city,
count(distinct c.customer_id) as total_cust,
count(o.order_id) as total_orders,
coalesce(sum(o.amount),0) as total_revenue
from Customers as c left join Orders as o on c.customer_id = o.customer_id
group by c.city
order by total_revenue desc