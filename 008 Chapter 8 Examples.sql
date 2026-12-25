use database learning_sql;
use schema learning_sql.public;
-- 12/6/2026
-- 8.0.0: Subqueries
-- Subqueries are a powerful tool that can be used in "select", "update", "insert", "delete" and "merge" statements
-- 8.1.0: Subqueries Defined
-- A subquery is a query that is contained within another SQL statement
-- The other SQL statement is referred to as an "containing statement" or "containing query"
-- Subqueries are always surrounded by parentheses and generally run prior to the containing statement
-- The result set of the subquery determines which operators the containing statement may use to intereact with the data returned by the subquery
select
    n_nationkey,
    n_name
from
    nation
where
    n_regionkey = (
        select
            r_regionkey
        from
            region
        where
            r_name = 'ASIA'
    );
select
    n.n_nationkey,
    n.n_name
from
    nation as n
    inner join region as r on n.n_regionkey = r.r_regionkey
where
    r.r_name = 'ASIA';
    -- 8.2.0: Subquery Types
    -- 8.2.1: Uncorrelated Subqueries
    --- Uncorrelated Subqueries
    -- Uncorrelated subqueries may be executed separately and does not reference anything from the containing query
    -- Most subqueries that you write will be of this type unless you are writing "update" or "delete" statements which include subqueries
    -- A subquery that returns a single number is called a "scalar subquery"
select
    n_nationkey,
    n_name
from
    nation
where
    n_regionkey <> (
        select
            r_regionkey
        from
            region
        where
            r_name = 'ASIA'
    );
    -- Multiple row, single column subqueries
    -- while you can't equate a single value to a set of values, you can determine if a single value can be found within a set of values
select
    n_nationkey,
    n_name
from
    nation
where
    n_regionkey in (
        select
            r_regionkey
        from
            region
        where
            r_name <> 'ASIA'
    );
-- You can also use the "not in" to return rows where a value is not found within the set returned by the query
select
    n_nationkey,
    n_name
from
    nation
where
    n_regionkey not in (
        select
            r_regionkey
        from
            region
        where
            r_name = 'AMERICA'
            or r_name = 'EUROPE'
    );
    -- It is possible to perform comparisons on each value in a set
    -- Let's say that you want to find all customers whose total number of orders in 1996 exceeded any customer's total numbers in 1997
    -- We're basically doing a "greater than the maximum"
select
    o_custkey,
    count(*) as num_orders
from
    orders
where
    1996 = date_part(year, o_orderdate)
group by
    o_custkey
having
    count(*) > all (
        select
            count(*)
        from
            orders
        where
            1997 = date_part(year, o_orderdate)
        group by
            o_custkey
    );
-- In compliment to the "all" operator, we have the "any" operator
    -- Instead comparing with all the rows, we only need to meet the condition with at least one row
    -- We find the highest individual order price for each year, excluding 1997, and sort the results by year in ascending order
select
    date_part(year, o_orderdate),
    max(o_totalprice)
from
    orders
where
    1997 <> date_part(year, o_orderdate)
group by
    date_part(year, o_orderdate)
order by
    1;
    --- We construct a containing query that finds any order from 1997 whose total price exceeds any of these values
select
    o_custkey,
    o_orderdate,
    o_totalprice
from
    orders
where
    1997 = date_part(year, o_orderdate)
    and o_totalprice > any (
        select
            max(o_totalprice)
        from
            orders
        where
            1997 <> date_part(year, o_orderdate)
        group by
            date_part(year, o_orderdate)
    );
    --- Multi-column Subqueries
select
    date_part(year, o_orderdate),
    max(o_totalprice)
from
    orders
group by
    date_part(year, o_orderdate)
order by
    1;
    -- now let's say we want to find the "custkey" and "orderdate" of these orders
    -- This SQL query finds the most expensive order in each year, including the customer who placed it, the exact order date, and the order price.
select
    o_custkey,
    o_orderdate,
    o_totalprice
from
    orders
where
    (date_part(year, o_orderdate), o_totalprice) in (
        select
            date_part(year, o_orderdate),
            max(o_totalprice)
        from
            orders
        group by
            date_part(year, o_orderdate)
    )
order by
    2;
-- 8.2.2: Correlated Subqueries
    -- A correlated subquery references one or more columns from the containing statemnt, which means that both the subquery and containing query must run together
    -- the key point is "o.o_custkey = c.c_custkey"
    -- the inner query references a column from the outer query
select
    c.c_name
from
    customer c
where
    1500000 <= (
        select
            sum(o.o_totalprice)
        from
            orders as o
        where
            o.o_custkey = c.c_custkey
    );
    -- Exists operator
    -- Subqueries are often used with the "exists operator" which is useful if you want to test for the existence of a particular relationship without regard for the quantity
    -- Let's say we want to find all customers who have ever placed an order over $50,000 without regard for the number of orders or the exact amount of the order
select
    c.c_name
from
    customer as c
where
    exists (
        select
            1
        from
            orders as o
        where
            o.o_custkey = c.c_custkey
            and o.o_totalprice > 500000
    );
-- Correlated Subqueries in Update and Delete Statements
delete from
    customer c
where
    not exists(
        select
            1
        from
            orders as o
        where
            o.o_custkey = c.c_custkey
            and o.o_orderdate > dateadd(year, -5, current_date)
    );
update
    customer c
set
    inactive = 'Y'
where
    not exists (
        select
            1
        from
            orders o
        where
            o.o_custkey = c.c_custkey
            and o.o_orderdate > dateadd(year, -5, current_date)
    );
    -- Adds a new column called inactive to the employee table.
    -- Marks employees as inactive ('Y') if their full name does not exist in the person table.
alter table
    employee
add
    inactive varchar(1);
update
    employee e
set
    e.inactive = 'Y'
where
    not exists (
        select
            1
        from
            person p
        where
            p.first_name || ' ' || p.last_name = e.emp_name
    );
-- 8.3.0: Subqueries as Data Sources
    -- 8.3.1: Subqueries in the from Clause
select
    c.c_name,
    o.total_dollars
from
    (
        select
            o_custkey,
            sum(o_totalprice) as total_dollars
        from
            orders
        where
            1998 = date_part(year, o_orderdate)
        group by
            o_custkey
        having
            sum(o_totalprice) >= 650000
    ) as o
    inner join customer c on c.c_custkey = o.o_custkey
order by
    1;
    -- 8.3.2: Common Table Expressions
    with big_orders as (
        select
            o_custkey,
            sum(o_totalprice) as total_dollars
        from
            orders
        where
            1998 = date_part(year, o_orderdate)
        group by
            o_custkey
        having
            sum(o_totalprice) >= 650000
    )
select
    c.c_name,
    big_orders.total_dollars
from
    big_orders
    inner join customer c on c.c_custkey = big_orders.o_custkey
order by
    1;
with big_orders as (
        select
            o_custkey,
            sum(o_totalprice) as total_dollars
        from
            orders
        where
            1998 = date_part(year, o_orderdate)
        group by
            o_custkey
        having
            sum(o_totalprice) >= 650000
    ),
    big_orders_with_names as (
        select
            c.c_name,
            big_orders.total_dollars
        from
            big_orders
            inner join customer c on c.c_custkey = big_orders.o_custkey
    )
select
    *
from
    big_orders_with_names
order by
    1;
    /****************/
    with dollar_ranges as (
        select
            *
        from
            (
                values
                    (3, 'Bottom Tier', 650000, 700000),
                    (2, 'Middle Tier', 700001, 730000),
                    (1, 'Top Tier', 730001, 9999999)
            ) as dr (range_num, range_name, low_val, high_val)
    ),
    big_orders as (
        select
            o_custkey,
            sum(o_totalprice) as total_dollars
        from
            orders
        where
            1998 = date_part(year, o_orderdate)
        group by
            o_custkey
        having
            sum(o_totalprice) >= 650000
    ),
    big_orders_with_names as (
        select
            c.c_name,
            big_orders.total_dollars
        from
            big_orders
            inner join customer c on c.c_custkey = big_orders.o_custkey
    )
select
    dr.range_name,
    sum(round(bon.total_dollars, 0)) rng_sum,
    listagg(bon.c_name, ',') within group (
        order by
            bon.c_name
    ) name_list
from
    big_orders_with_names as bon
    inner join dollar_ranges as dr on bon.total_dollars between dr.low_val
    and dr.high_val
group by
    dr.range_name;
    /****************/
    with dollar_ranges as (
        select
            *
        from
            (
                values
                    (3, 'Bottom Tier', 650000, 700000),
                    (2, 'Middle Tier', 700001, 730000),
                    (1, 'Top Tier', 730001, 9999999)
            ) as dr (range_num, range_name, low_val, high_val)
    )
select
    *
from
    dollar_ranges;