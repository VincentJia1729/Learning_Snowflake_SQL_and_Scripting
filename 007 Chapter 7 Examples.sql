use database learning_sql;
use schema learning_sql.public;
-- 12/6/2026
-- 7.0.0: Grouping and Aggregates
-- 7.1.0: Grouping Concepts
select
    o_custkey
from
    orders
group by
    o_custkey;
select
    o_custkey,
    sum(o_totalprice) as total_sales,
    count(*) as number_of_orders
from
    orders
group by
    o_custkey;
select
    o_custkey,
    sum(o_totalprice) as total_sales,
    count(*) as number_of_orders
from
    orders
group by
    o_custkey
having
    sum(o_totalprice) >= 1800000
    or count(*) >= 8;
    -- 7.2.0: Aggregate Functions
    -- If your query does not include a "group by" clause, there is still a group, it just happens to contain all of the rows in the data set
select
    count(*) as num_orders,
    min(o_totalprice) as min_price,
    max(o_totalprice) as max_price,
    avg(o_totalprice) as avg_price
from
    orders;
select
    date_part(year, o_orderdate) as order_year,
    count(*) as num_orders,
    min(o_totalprice) as min_price,
    max(o_totalprice) as max_price,
    avg(o_totalprice) as avg_price
from
    orders
group by
    date_part(year, o_orderdate);
-- 7.2.1: Count() Functions
select
    count(*) as total_orders,
    count(distinct o_custkey) as num_customers,
    count(distinct date_part(year, o_orderdate)) as num_years
from
    orders;
select
    count_if(1992 = date_part(year, o_orderdate)) as num_1992,
    count_if(1995 = date_part(year, o_orderdate)) as num_1995
from
    orders;
-- 7.2.2: Min(), Max(), Avg(), and Sum() Functions
select
    date_part(year, o_orderdate) as year,
    min(o_orderdate) as first_order,
    max(o_orderdate) as last_order,
    avg(o_totalprice) as avg_price,
    sum(o_totalprice) as tot_sales
from
    orders
group by
    date_part(year, o_orderdate);
-- 7.2.3: Listagg() Function
    -- Listagg() is useful when flattening data, such as JSON or XML files
select
    r.r_name,
    listagg(n.n_name, ',') within group (
        order by
            n.n_name
    ) as nation_list
from
    region r
    inner join nation n on r.r_regionkey = n.n_regionkey
group by
    r.r_name;
select
    r.r_name,
    listagg(n.n_name, ',') within group (
        order by
            n.n_name
    ) as nation_list
from
    region r
    inner join nation n on r.r_regionkey = n.n_regionkey
group by
    r.r_name
order by
    r.r_name;
-- 7.3.0: Generating Groups
    --- We will group data by multiple columns, using expressions, and generate rollups within groups
    -- 7.3.1: Multicolumn Grouping
select
    n.n_name,
    c.c_mktsegment,
    count(*)
from
    customer c
    inner join nation n on c.c_nationkey = n.n_nationkey
where
    n.n_regionkey = 1
group by
    n.n_name,
    c.c_mktsegment
order by
    n.n_name,
    c.c_mktsegment;
    -- 7.3.2: Grouping Using Expressions
select
    date_part(year, o.o_orderdate) as year,
    datediff(month, o.o_orderdate, l.l_shipdate) as months_to_ship,
    count(*)
from
    orders o
    inner join lineitem l on o.o_orderkey = l.l_orderkey
where
    o.o_orderdate >= cast('01-JAN-1997' as date)
group by
    date_part(year, o.o_orderdate),
    datediff(month, o.o_orderdate, l.l_shipdate)
order by
    date_part(year, o.o_orderdate),
    datediff(month, o.o_orderdate, l.l_shipdate);
select
    date_part(year, o.o_orderdate) as year,
    datediff(month, o.o_orderdate, l.l_shipdate) as months_to_ship,
    count(*)
from
    orders o
    inner join lineitem l on o.o_orderkey = l.l_orderkey
where
    o.o_orderdate >= cast('01-JAN-1997' as date)
group by
    all
order by
    date_part(year, o.o_orderdate),
    datediff(month, o.o_orderdate, l.l_shipdate);
-- 7.3.3: Generating Rollups
select
    n.n_name,
    c.c_mktsegment,
    count(*)
from
    customer c
    inner join nation n on c.c_nationkey = n.n_nationkey
where
    n.n_regionkey = 1
group by
    n.n_name,
    c.c_mktsegment
order by
    1,
    2;
-- let's say that you want to know the total count for each country across all market segments
    -- this can be accomplished by using the rollup option of the group by clause
select
    n.n_name,
    c.c_mktsegment,
    count(*)
from
    customer c
    inner join nation n on c.c_nationkey = n.n_nationkey
where
    n.n_regionkey = 1
group by
    rollup(n.n_name, c.c_mktsegment)
order by
    1,
    2;
-- If you want subtotals for each market segment instead, you can write
select
    n.n_name,
    c.c_mktsegment,
    count(*)
from
    customer c
    inner join nation n on c.c_nationkey = n.n_nationkey
where
    n.n_regionkey = 1
group by
    rollup(c.c_mktsegment, n.n_name)
order by
    1,
    2;
-- If you need subtotals for both "market segments" and "region names", you can use the cube() function
select
    n.n_name,
    c.c_mktsegment,
    count(*)
from
    customer c
    inner join nation n on c.c_nationkey = n.n_nationkey
where
    n.n_regionkey = 1
group by
    cube(c.c_mktsegment, n.n_name)
order by
    1,
    2;
-- the logic is a bit hard to follow. We can make it easier by using some flags
    -- the built in "grouping()" function tells if an associated column is in a grouping
    -- "0" is for included
    -- "1" is for not included.
    -- Personally, this feels a bit confusing, but there must a trade-off somewhere which makes this worth it
select
    n.n_name,
    c.c_mktsegment,
    count(*),
    grouping(n.n_name) as name_sub,
    grouping(c.c_mktsegment) as mktseg_sub
from
    customer c
    inner join nation n on c.c_nationkey = n.n_nationkey
where
    n.n_regionkey = 1
group by
    cube(c.c_mktsegment, n.n_name)
order by
    1,
    2;
-- 7.4.0: Filtering on Grouped Data
select
    o_custkey,
    sum(o_totalprice)
from
    orders
where
    1998 = date_part(year, o_orderdate)
group by
    o_custkey
having
    sum(o_totalprice) >= 700000
order by
    1;
-- 7.5.0: Filtering with Snowsight
-- this feature is deprecated