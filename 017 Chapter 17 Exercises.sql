use database learning_sql;
use schema learning_sql.public;

-- Chapter 17

-- Exercise 17-1
-- Write a scalar UDF named fn_circle_area() that takes a single numeric parameter
-- p_radius and returns the area of a circle (π * p_radius²). The UDF should return type
-- float.
create function fn_circle_area(p_radius number)
returns float 
language sql 
as 
'pi() * square(p_radius)';

select fn_circle_area(5);

-- Exercise 17-2
-- Write a table function named fn_get_parts_by_type() with a single parame
-- ter p_type_name (type varchar). The table function should return a result set consist
-- ing of the p_partkey and p_name columns from the Part table, for rows
-- whose p_type column matches the parameter value. Call the function with parameter
-- value 'SMALL PLATED NICKEL' or 'PROMO BRUSHED STEEL', both of which should
-- return 23 rows.
create function fn_get_parts_by_type(p_type_name varchar)
returns table 
    (
    p_partkey number,
    p_name varchar
    )
language sql
as 
'select p_partkey, p_name from part
where p_type = p_type_name';

select *
from table(fn_get_parts_by_type('SMALL PLATED NICKEL'));

-- Exercise 17-3
-- Query the fn_get_parts_by_type() table function created in Exercise 17-2, but
-- instead of passing in a string (i.e., 'SMALL PLATED NICKEL'), join the table function to
-- a query against the Part table that retrieves the distinct set of values where p_type is
-- like 'STANDARD % STEEL'. Retrieve only the columns returned by the table function.
select gpt.*
from 
    (
    select distinct p_type from part 
    where p_type like 'STANDARD % STEEL'
    ) as p 
cross join table(fn_get_parts_by_type(p.p_type)) as gpt;



-- Exercise 17-4
-- Execute the query select 23 * 75. Run another query to find the query_id of the
-- query you just executed
select 23 * 75;

select 
    query_id,
    substr(query_text,1,23) as partial_query_text
from 
    table(information_schema.query_history(result_limit => 10))
where query_text like '%75%';