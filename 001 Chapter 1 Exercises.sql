use database learning_sql;
use schema learning_sql.public;
-- Exercise 1-1
-- Write a query to retrieve the n_nationkey and n_name columns from the Nation table. Sort the rows by n_name values.
select
    n_nationkey,
    n_name
from
    nation
order by
    n_name;
    -- Exercise 1-2
    -- Write a query to retrieve the n_nationkey and n_name columns from the Nation table, but only for those rows with a value of 3 for n_regionkey.
select 
    n_nationkey,
    n_name
from 
    nation
where 
    n_regionkey = 3;
    -- Exercise 1-3
    -- Write a query to retrieve the n_nationkey and n_name columns from the Nation table and join to the Region table (using the r_regionkey column) to retrieve only those nations belonging to the Africa region (r_name = 'AFRICA').
select 
    n_nationkey, 
    n_name
from 
    nation
    inner join region
    on nation.n_nationkey = region.r_regionkey
where 
    region.r_name = 'AFRICA';
    -- Exericse 1-4
    -- Retrieve the s_name and s_acctbal columns from the Supplier table. Sort by s_acctbal in descending order and retrieve only the first 10 rows (which will be the 10 suppliers with the highest s_acctbal values).
select 
    top 10
    s_name,
    s_acctbal
from 
    supplier 
order by 
    s_acctbal desc;