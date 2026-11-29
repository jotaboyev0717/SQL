use sql_batch
go

create table testtable (
	col1 varchar(100)
	)

insert into testtable (col1)
VALUES
('A001/DJ-402\44\_/100/2015'),
('A001\_\DJ-402\44\_/100/2015'),
('A001_DJ-402-2014-2015'),
('A002_DJ-401-2014-2015'),
('A001/DJ_401'),
('A001/DJ_402\44'),
('A001/DJ_402\44\2015'),
('A001/DJ-402%45\2015/200'),
('A001/DJ_402\45\2015%100'),
('A001/DJ_402%45\2015/300'),
('A001/DJ-402\44');

--1
select * from salesman
WHERE city = 'Paris' OR city = 'Rome'

--2
select * from salesman 
WHERE city in ('Paris', 'Rome')

--3
select * from salesman 
WHERE city NOT in ('Paris', 'Rome')

--4
select * from customer
WHERE customer_id in (3007, 3008, 3009)

--5
select * from salesman Where commission between 0.12 and 0.14

--6
select * from orders
where (purch_amt between 500 and 5000) and purch_amt not in (948.50, 1983.43)

--7 like use for more letters
select * from salesman
where name like '[B-K]%'

select * from salesman
where name between 'A' and 'L'

--8
select * from salesman where name not between 'A' and 'L'

--9
select * from customer
where cust_name like 'B%'

--10
select * from customer
where cust_name like '%n'

--11
select * from salesman 
where name like 'N__l%'

--12 ????
select * from testtable

SELECT col1
FROM testtable
WHERE col1 LIKE '%\_%' ESCAPE '\';

--20
select * from customer
where grade is null

--21
select * from customer
where grade is not null

--22
select * from emp_details
where emp_lname like 'D%'