use database learning_sql;
use schema learning_sql.public;


describe table customer;

describe table orders;

select 
    o_orderkey,
    o_orderstatus, 
    o_orderdate,
    c_name
from 
    orders inner join customer
    on orders.o_custkey = customer.c_custkey
limit 
    10;

select  
    o.o_orderkey,
    o.o_orderstatus,
    o.o_orderdate,
    c.c_name
from 
    orders as o
    join customer as c
    on o.o_custkey = c.c_custkey
limit 
    10;

create table customer_simple (custkey, custname)
    as select *
    from (values (101, 'BOB'), (102, 'KIM'), (103, 'JIM'));

select *
from customer_simple;

create table orders_simple (ordernum, custkey)
as select *
from (values (990,101), (991,102), (992,101), (993,104));

select *
from orders_simple;

select 
    o.ordernum,
    o.custkey,
    c.custname
from 
    orders_simple as o 
    inner join 
    customer_simple as c
    on o.custkey = c.custkey;



select 
    o.ordernum,
    o.custkey,
    c.custname
from 
    orders_simple as o 
    left outer join 
    customer_simple as c
    on o.custkey = c.custkey;

select 
    o.ordernum,
    o.custkey,
    c.custname
from 
    orders_simple as o 
    right outer join 
    customer_simple as c
    on o.custkey = c.custkey;

select 
    years.yearnum, 
    qtrs.qtrname,
    qtrs.startmonth,
    qtrs.endmonth
from 
    (values (2020), (2021), (2022)) as years (yearnum)
cross join 
    (values ('Q1',1,3), ('Q2', 4,6), ('Q3',7,9), ('Q4',10,12)) as qtrs(qtrname, startmonth, endmonth)
order by 1,2;