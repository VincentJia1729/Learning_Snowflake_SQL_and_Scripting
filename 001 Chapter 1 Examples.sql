use database learning_sql;
use schema learning_sql.public;

select *
from region;

describe table region;

show terse tables in public;

-- The correct order is 
-- SELECT
-- FROM
-- WHERE
-- GROUP BY 
-- HAVING
-- QUALIFY
-- ORDER BY
-- LIMIT

select 'Welcome to SQL';

describe table nation;

select 
    n_nationkey,
    n_name,
    n_regionkey
from 
    nation;

select 
    'Welcome to SQL' as welcome_message,
    5 * 3.14 as circumference,
    dayname(current_date) as day_of_week;

select 
    n_regionkey
from 
    nation;

select 
    distinct n_regionkey
from 
    nation; 

select 
    n_nationkey, 
    n_name as nation_name,
    r_name as region_name
from 
    nation 
    inner join region
    on nation.n_regionkey = region.r_regionkey;

select *
from (values
    ('JAN',1),
    ('FEB',2),
    ('MAR',3),
    ('APR',4),
    ('MAY',5),
    ('JUN',6),
    ('JUL',7),
    ('AUG',8),
    ('SEP',9),
    ('OCT',10),
    ('NOV',11),
    ('DEC',12)) AS months (month_name, month_num);

select 
    n_name
from 
    nation
where 
    n_name like 'U%';

select 
    n_name
from 
    nation
where 
    n_name like 'U%'
    or n_name like 'A%';

select 
    r_name as region_name,
    count(*) as number_of_countries
from 
    nation inner join region 
    on nation.n_regionkey = region.r_regionkey
group by 
    r_name;

describe table supplier;

select 
    n_name as nation_name,
    count(*) as number_of_suppliers,
from 
    supplier inner join nation 
    on supplier.s_nationkey = nation.n_nationkey
group by 
    n_name;
    

select 
    n_name as nation_name,
    count(*) as number_of_suppliers,
from 
    supplier inner join nation 
    on supplier.s_nationkey = nation.n_nationkey
group by 
    n_name
having count(*) > 300;

select 
    n_name as nation_name,
    count(*) as number_of_suppliers,
from 
    supplier inner join nation 
    on supplier.s_nationkey = nation.n_nationkey
where 
    n_name like '%A'
group by 
    n_name
having count(*) > 300;

select 
    n_name,
    rank() over (order by length(n_name) desc) as length_rank
from 
    nation;


select 
    n_name,
    rank() over (order by length(n_name) desc) as length_rank
from 
    nation
qualify 
    length_rank <= 5;

select 
    s_name, 
    s_acctbal
from 
    supplier 
order by 
    s_acctbal desc;


select 
    s_name, 
    s_acctbal
from 
    supplier 
order by 
    2 desc;

select 
    s_name, 
    s_acctbal
from 
    supplier 
order by 
    s_acctbal desc
limit 10;

select 
    s_name, 
    s_acctbal
from 
    supplier 
order by 
    s_acctbal desc
limit 10 offset 7390;

select 
    s_name, 
    s_acctbal
from 
    supplier
order by 
    s_acctbal asc
limit 10;

select 
    top 10 s_name, 
    s_acctbal
from   
    supplier
order by 
    s_acctbal desc;