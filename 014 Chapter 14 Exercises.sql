use database learning_sql;
use schema learning_sql.public;
select
    date_part(year, o_orderdate) as order_year,
    count(*) as num_orders,
    sum(o_totalprice) as tot_sales
from
    orders
group by
    date_part(year, o_orderdate);
    -- Exercise 14-1
select
    date_part(year, o_orderdate) as order_year,
    count(*) as num_orders,
    sum(o_totalprice) as tot_sales,
    rank() over (
        order by
            count(*) desc
    ) as ordr_rnk,
    rank() over (
        order by
            sum(o_totalprice) desc
    ) as sls_rnk
from
    orders
group by
    date_part(year, o_orderdate);
-- Exercise 14-2
select
    date_part(year, o_orderdate) as order_year,
    count(*) as num_orders,
    sum(o_totalprice) as tot_sales,
    rank() over (
        order by
            count(*) desc
    ) as ordr_rnk,
    rank() over (
        order by
            sum(o_totalprice) desc
    ) as sls_rnk
from
    orders
group by
    date_part(year, o_orderdate) qualify ordr_rnk in (2, 6)
    or sls_rnk in (2, 6);
-- Exercise 14-3
select
    date_part(year, o_orderdate) as order_year,
    count(*) as num_orders,
    sum(o_totalprice) as tot_sales,
    sum(sum(o_totalprice)) over() grnd_tot_sales
from
    orders
group by
    date_part(year, o_orderdate);
-- Exercise 14-4
select
    date_part(year, o_orderdate) as order_year,
    count(*) as num_orders,
    sum(o_totalprice) as tot_sales,
    sum(sum(o_totalprice)) over (
        order by
            date_part(year, o_orderdate) rows unbounded preceding
    ) as rng_tot_sales
from
    orders
group by
    date_part(year, o_orderdate);