--cross join


select * from Customers
select * from Orders;
select * from Customers cross join orders;

----cross join

select * from Customers -- 13
select * from Orders; -- 10
--cross join = m* n = 13*10 = 130 rows retrun 
select * from Customers cross join orders;

--Yes brother, CROSS JOIN is genuinely useful, but it is used less frequently than INNER JOIN and LEFT JOIN.

--Your doubt is completely valid. Why would we combine Samadhan with a laptop when he never purchased a laptop?
--That seems meaningless until we have a business requirement that needs those combinations.

--Let me explain with real-world Data Science examples.
--1. Product recommendation systems
--Imagine you're working as a Data Scientist at Amazon.

--You have three customers and three products.
--Customers
--ID	Name
--1	Nanda
--2	Rohit
--3	Pooja
 
 --Products
--ID	Product
--101	Laptop
--102	Mobile
--103	Headphones
--Your manager asks you to generate potential product recommendations for every customer.

--First, you can generate candidate combinations using CROSS JOIN.
--SELECT c.customer_name, p.product_name
--FROM Customers AS c
--CROSS JOIN Products AS p;


--Then a machine learning model can predict the probability of each customer purchasing each product.
--Illustrative purchase probabilities
--Customer
--Laptop

--Mobile

--Headphones

--Nanda
--92%


--35%


--78%


--Rohit


--24%


--88%


--42%


--Pooja


--15%


--46%


--95%



--Hypothetical model predictions, not actual customer data.
--Based on these predictions, you might recommend laptops to Nanda, mobiles to Rohit and headphones to Pooja.

--CROSS JOIN generates the candidates; the machine learning model makes the predictions. 
--Large recommendation systems generally use more efficient candidate-generation methods rather than
--combining every customer with every product.