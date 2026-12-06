--1
select sum(purch_amt) from orders 

--2
select avg(purch_amt) from orders 

--3 count
select count(distinct salesman_id) from orders

--4
select count(salesman_id) from customer

--5
select count(*) from customer where grade is not null

SELECT COUNT(ALL grade)
FROM customer

--6
select max(purch_amt) from orders 

--7
select min(purch_amt) from orders 

--8
select city, max(grade) as max from customer
group by city

--9
select customer_id, max(purch_amt) from orders group by customer_id

--10
select customer_id, ord_date, max(purch_amt) as max
from orders 
group by customer_id, ord_date

--11
select salesman_id, max(purch_amt) 
from orders
where ord_date = '2012-08-17'
group by salesman_id

--12 
select customer_id, ord_date, max(purch_amt)
from orders
--where purch_amt > 2000.0
group by customer_id, ord_date
having max(purch_amt) > 2000.0

--13
select customer_id, ord_date, max(purch_amt)
from orders
group by customer_id, ord_date
having max(purch_amt) between 2000 and 6000

--14
select customer_id, ord_date, max(purch_amt)
from orders
group by customer_id, ord_date
having max(purch_amt) in (2000, 3000, 5760, 6000)

--15
select customer_id, max(purch_amt)
from orders
group by customer_id
having customer_id between 3002 and 3007

--16
select customer_id, max(purch_amt)
from orders
group by customer_id
having max(purch_amt) > 1000 and customer_id between 3002 and 3007

--17
select salesman_id, max(purch_amt)
from orders
group by salesman_id
having salesman_id between 5003 and 5008

--18
select count(*) as count
from orders
where ord_date = '2012-08-17'

--19
select count(*)
from salesman
where city is not null

--20
select ord_date, salesman_id, count(distinct ord_date)
from orders
group by ord_date, salesman_id

--21
select avg(pro_price) AS "Average Price"
from item_mast

--22
select count(*)
from item_mast
where pro_price >= 350

--23
select avg(pro_price) as "Average Price	", pro_com
from item_mast
group by pro_com

--24
select sum(dpt_allotment) as sum
from emp_department

--25
select EMP_DEPT, count(emp_fname) as count
from emp_details
group by EMP_DEPT



