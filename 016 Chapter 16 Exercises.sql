use database learning_sql;
use schema learning_sql.public;
-- Chapter 16 Exercises
-- 12/23/2026
-- Exercise 16-1
-- Turn the following anonymous script into a stored procedure named rectangle_
-- area() with numeric parameters p_width and p_length:
-- declare
--   v_width number := 5;
--   v_height number := 8;
-- begin
--   return v_width * v_height;
-- end;
create procedure rectangle_area(p_width number, p_length number)
    returns number
    language sql
    as begin return p_width * p_length;
end;
call rectangle_area(5, 8);
-- Exercise 16-2
-- Write a stored procedure named get_parts_by_type() with a single parameter
-- p_type_name (type varchar). The stored procedure should return a result set consist
-- ing of the p_partkey and p_name columns from the Part table, for rows whose
-- p_type column matches the parameter value.  Call the procedure with parameter
-- value 'SMALL PLATED NICKEL' or 'PROMO BRUSHED STEEL', both of which should
-- return 23 rows.

create procedure get_parts_by_type(p_type_name varchar)
returns table(partkey number, name varchar)
language sql
as 
declare 
    v_results resultset;
begin
    v_results := (
        select p_partkey, p_name from part 
        where p_type = :p_type_name
        );
    return table(v_results);
end;

call get_parts_by_type('PROMO BRUSHED STEEL');