--1
select salesman.name, customer.cust_name, customer.city
from salesman
inner join customer
on salesman.city = customer.city

--2
select orders.ord_no, orders.purch_amt, customer.cust_name, customer.city
from customer
right join orders
on customer.customer_id = orders.customer_id
where orders.purch_amt between 500 and 2000

--3
select c.cust_name, c.city, s.name, s.commission
from customer as c
inner join salesman as s
on c.salesman_id = s.salesman_id

--4
select c.cust_name as "Customer name", c.city, s.name "Salesman", s.commission
from customer as c
right join salesman as s
on c.salesman_id = s.salesman_id
where s.commission > 0.12

--5
select c.cust_name as "Customer name", c.city, s.name "Salesman",s.city, s.commission
from customer as c
inner join salesman as s
on c.salesman_id = s.salesman_id
where s.commission > 0.12 and s.city <> c.city
