use database learning_sql;
use schema learning_sql.public;
-- Working with Sets
select
    1 as numeric_col,
    'ABC' as string_col
union
select
    2 as numeric_col,
    'XYZ' as string_col;
select
    1 as numeric_col,
    'ABC' as string_col
union
select
    2 as numeric_col,
    'XYZ' as string_col,
    99 as extra_col;
    -- the above returns an error due to the extra column
select
    1 as numeric_col,
    'ABC' as string_col
union
select
    'DEF' as numeric_col,
    'XYZ' as string_col;
    -- the above returns error to type mismatch
select
    integer_val
from
    (
        values
            (1),(2),(4),(7),(9)
    ) as set_a (integer_val)
union
select
    integer_val
from
    (
        values
            (2),(6),(7)
    ) as set_b (integer_val);
-- notice how union automatically removes duplicates
select
    integer_val
from
    (
        values
            (1),(2),(4),(7),(9)
    ) as set_a (integer_val)
union all
select
    integer_val
from
    (
        values
            (2),(6),(7)
    ) as set_b (integer_val);
-- notice that "union all" doesn't remove duplicates
select
    distinct o_custkey
from
    orders
where
    o_totalprice > 350000
    and date_part(year, o_orderdate) = 1992
union
select
    distinct o_custkey
from
    orders
where
    o_totalprice > 350000
    and date_part(year, o_orderdate) = 1993;
select
    distinct o_orderdate
from
    orders
intersect
select
    distinct l_shipdate
from
    lineitem
order by
    o_orderdate;
-- when using set operations, when sorting, you are not allowed to sort by the variables in the first query

select
    distinct o_orderdate
from
    orders
intersect
select
    distinct l_shipdate
from
    lineitem
order by
    l_shipdate;
-- this returns an error because we are not allowed to sort by the variables in the below query

-- example 1
-- the below example takes everything except the intersection...
-- I don't see the benefit of this...
(select integer_val
        from (values (1), (2), (4), (7), (9))
        as 
set_a (integer_val)
except
        select integer_val
        from (values (3), (5), (7), (9))
        as 
set_b (integer_val)
)
union
(select integer_val
        from (values (3), (5), (7), (9))
        as 
set_b (integer_val)
except
        select integer_val
        from (values (1), (2), (4), (7), (9))
        as 
set_a (integer_val)
);