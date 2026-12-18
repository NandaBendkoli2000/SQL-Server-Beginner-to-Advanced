-- Right joins

select * from Orders;
select * from Customers as c right join orders as o on c.customer_id = o.customer_id;


--Q1. Basic RIGHT JOIN
--Display all order IDs, product names and customer names. Include orders that have no matching customer.
--RIGHT JOIN
select o.order_id,o.product_name,c.customer_name 
from Customers as c right join orders as o on c.customer_id = o.customer_id

--Q2. Selecting multiple columns
--Display order ID, product name, order amount, order status, customer name and city for all orders, including unmatched orders.
--RIGHT JOIN + SELECT
select o.order_id,o.product_name,o.amount,o.order_status,c.customer_name, c.city
from Customers as c right join orders as o on c.customer_id = o.customer_id

--Q3. Finding unmatched orders
--Display order ID, product name and amount for orders that have no matching customer.
--RIGHT JOIN + IS NULL
select o.order_id,o.product_name, o.amount
from Customers as c right join orders as o on c.customer_id = o.customer_id
where c.customer_id is null;

--Q4. Filtering orders
--Display order ID, customer name, product name and amount for all Delivered orders,
--including Delivered orders without matching customers.
--RIGHT JOIN + WHERE
select o.order_id,c.customer_name, o.product_name, o.amount 
from Customers as c right join orders as o on c.customer_id = o.customer_id
where o.order_status = 'Delivered'

--Q5. Sorting results
--Display all order IDs, customer names, product names and amounts. 
--Arrange the results from highest to lowest order amount.
--RIGHT JOIN + ORDER BY
select o.order_id,c.customer_name, o.product_name, o.amount
from Customers as c right join orders as o on c.customer_id = o.customer_id
order by o.amount desc;

--Q6. Handling NULL values
--Display all order IDs, product names and customer names. Replace missing customer names with 'Unknown Customer'.
--RIGHT JOIN + COALESCE
select o.order_id, o.product_name, coalesce(c.customer_name,'Unknown Customer')
from Customers as c right join orders as o on c.customer_id = o.customer_id


--Q7. Counting orders
--Display order-status-wise total number of orders, 
--number of orders with matching customers and number of orders without matching customers.
--RIGHT JOIN + COUNT + GROUP BY
select count(o.order_id) as total_orders,
      count(c.customer_id) as matched_customer,
      count(o.order_id)-count(c.customer_id) as unmacthed_customer,
      o.order_status
from Customers as c right join orders as o on c.customer_id = o.customer_id
group by o.order_status

--Q8. Filtering inside JOIN
--Display all order IDs, product names, customer names and cities.
--Match customer details only for customers who live in Pune. Preserve every order.
--RIGHT JOIN + ON + Filtering
select o.order_id,o.product_name, c.customer_name, c.city
from Customers as c right join orders as o on c.customer_id = o.customer_id
and c.city = 'Pune'

--Q9. Aggregated filtering
--Display order-status-wise total order count and total order amount.
--Include unmatched orders and display only statuses whose total order amount exceeds 20000.
--RIGHT JOIN + SUM + COUNT + GROUP BY + HAVING
select o.order_status, count(o.order_id) as total_order, sum(o.amount) as total_amount
from Customers as c right join orders as o on c.customer_id = o.customer_id
group by o.order_status
having sum(o.amount) > 20000

--Q10. City-wise revenue analysis
--Display city-wise total number of unique matched customers, total number of orders and total revenue.
--Group orders without matching customers under 'Unknown City'.
--Include all orders and sort by total revenue in descending order.
--RIGHT JOIN + COALESCE + COUNT DISTINCT + SUM + GROUP BY + ORDER BY

select 
       (count(distinct c.customer_id)) as total_customer,
       count(o.order_id) as total_order,
       sum(o.amount) as total_revenue,
       coalesce(c.city,'Unknown city') as city
from Customers as c right join orders as o on c.customer_id = o.customer_id
group by c.city
order by total_revenue desc



