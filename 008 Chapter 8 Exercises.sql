use database learning_sql;
use schema learning_sql.public;
/* 12/7/2026*/
/* Chapter 8 Exercises*/
-- Exercise 8-1
-- Write a query against the Nation table that uses an uncorrelated subquery on the
-- Region table to return the names of all nations except those in the America and Asia
-- regions.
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
            r_name in ('AMERICA', 'ASIA')
    );
    -- Exercise 8-2
    -- Generate the same results as Exercise 8-1, but using a correlated subquery against the
    -- Region table.
select
    n_nationkey,
    n_name
from
    nation as n
where
    not exists (
        select
            1
        from
            region as r
        where
            r.r_regionkey = n.n_regionkey
            and r_name in ('AMERICA', 'ASIA')
    );
    -- Exercise 8-3
    -- Write a query against the Customer table that returns the c_custkey and c_name col
    -- umns for all customers who placed exactly four orders in 1997. Use an uncorrelated
    -- subquery against the Orders table
select
    c_custkey,
    c_name
from
    customer
where
    c_custkey in (
        select
            o_custkey
        from
            orders
        where
            date_part(year, o_orderdate) = 1997
        group by
            o_custkey
        having
            count(*) = 4
    );
    -- Exercise 8-4
    -- Modify the query from Exercise 8-3 to return the same results, but with a correlated
    -- subquery.
select
    c_custkey,
    c_name
from
    customer as c
where
    4 = (
        select
            count(*)
        from
            orders as o
        where
            date_part(year, o_orderdate) = 1997
            and o.o_custkey = c.c_custkey
    );