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

--6
select o.ord_no, o.ord_date, o.purch_amt, c.cust_name, c.grade, s.name, s.commission
from orders as o
inner join customer as c
on o.customer_id = c.customer_id
inner join salesman as s
on s.salesman_id = c.salesman_id

--7


--8
select c.cust_name, c.city, c.grade, s.name, s.city
from customer as c
left join salesman as s
on c.salesman_id = s.salesman_id
order by c.customer_id asc

--9
select c.cust_name, c.city, c.grade, s.name, s.city
from customer as c
left join salesman as s
on c.salesman_id = s.salesman_id
where c.grade < 300
order by c.customer_id asc

--10
select c.cust_name, c.city, c.grade, o.ord_no, o.ord_date
from orders as o
left join customer as c
on o.customer_id = c.customer_id
order by o.ord_date asc

--11
select c.cust_name, c.city, o.ord_no, o.ord_date, o.purch_amt, s.name, s.commission
from customer as c
inner join orders as o
on c.customer_id = o.customer_id
inner join salesman as s
on s.salesman_id = o.salesman_id

--12
select c.cust_name, c.city
from customer as c
left join salesman as s
on c.salesman_id = s.salesman_id
order by s.salesman_id

--13

--24


--25
select im.pro_name, im.pro_price, cm.com_name
from company_mast as cm
inner join item_mast as im
on cm.com_id = im.pro_com and im.pro_price = (
											select max(i.pro_price)
											from item_mast as i
											where cm.com_id = i.pro_com)
)


--26
select dt.EMP_IDNO, dt.EMP_FNAME, dt.EMP_LNAME, dp.dpt_code, dp.dpt_name, dp.dpt_allotment
from emp_department as dp
inner join emp_details as dt
on dp.dpt_code = dt.EMP_DEPT

--27
select dt.EMP_FNAME, dt.EMP_LNAME, dp.dpt_name, dp.dpt_allotment
from emp_department as dp
inner join emp_details as dt
on dp.dpt_code = dt.EMP_DEPT

--28
select dt.EMP_FNAME, dt.EMP_LNAME
from emp_department as dp
inner join emp_details as dt
on dp.dpt_code = dt.EMP_DEPT
where dp.dpt_allotment > 50000

--29
select dp.dpt_name
from emp_department as dp
inner join emp_details as dt
on dp.dpt_code = dt.EMP_DEPT
group by dp.dpt_name
having count(*) > 2
