use database learning_sql;
use schema learning_sql.public;
-- 12/6/2026
-- Exercise 7-1
-- Write a query to count the number of rows in the Supplier table, along with deter
-- mining the minimum and maximum values of the s_acctbal column.
select
    count(*),
    min(s_acctbal) as min_acctbal,
    max(s_acctbal) as max_acctbal
from
    supplier;
    -- Exercise 7-2
    -- Modify the query from Exercise 7-1 to perform the same calculations, but for each
    -- value of s_nationkey rather than for the entire table
select
    s_nationkey,
    count(*),
    min(s_acctbal) as min_acctbal,
    max(s_acctbal) as max_acctbal
from
    supplier
group by
    s_nationkey;
    -- Exercise 7-3
    -- Modify the query from Exercise 7-2 to return only those rows with more than 300
    -- suppliers per s_nationkey value
select
    s_nationkey,
    count(*),
    min(s_acctbal) as min_acctbal,
    max(s_acctbal) as max_acctbal
from
    supplier
group by
    s_nationkey
having
    count(*) > 300;
    -- Exercise 7-4
    -- Using the query from Exercise 7-2, I can join to the Nation table using s_nationkey,
    -- and add Nation.n_regionkey to the group by clause, as in:
    -- PUBLIC>select n.n_regionkey, s.s_nationkey,
    --          count(*), min(s.s_acctbal), max(s.s_acctbal)
    --        from supplier as s
    -- inner join nation n
    --          on s.s_nationkey = n.n_nationkey
    --        group by n.n_regionkey, s.s_nationkey;
    -- Modify this query to generate rows for rollups for each n_regionkey value, rollups
    -- for each s_nationkey value, and a single rollup across all rows.
select
    n.n_regionkey,
    s.s_nationkey,
    count(*),
    min(s.s_acctbal),
    max(s.s_acctbal)
from
    supplier as s
    inner join nation n on s.s_nationkey = n.n_nationkey
group by
    cube(n.n_regionkey, s.s_nationkey);