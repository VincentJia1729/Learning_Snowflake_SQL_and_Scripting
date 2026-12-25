use database learning_sql;
use schema learning_sql.public;
-- Chapter 12 Exercises
-- Exercise 12-1
create view region_totalsales_vw as
select
    r.r_name as region_name,
    sum(o.o_totalprice) as sum_totalprice
from
    region r
    inner join nation n on r.r_regionkey = n.n_regionkey
    inner join customer c on c.c_nationkey = n.n_nationkey
    inner join orders o on o.o_custkey = c.c_custkey
group by
    r.r_name;
select
    *
from
    region_totalsales_vw;
    -- Exericse 12-2
    create view supplier_vw as
select
    s_suppkey as supplier_key,
    s_name as supplier_name,
    concat(
        translate(
            substr(s_phone, 1, length(s_phone) - 4),
            '0123456789',
            '**********'
        ),
        right(s_phone, 4)
    ) as partial_phone,
    case
        when s_acctbal < 0 then 'negative'
        else 'positive'
    end as account_status
from
    supplier;

select *
from supplier_vw;