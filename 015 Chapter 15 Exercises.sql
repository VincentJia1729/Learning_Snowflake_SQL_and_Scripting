use database learning_sql;
use schema learning_sql.public;


-- 12/22/2026
-- Chapter 15 Exercises

-- Exercise 15-1
-- Write a script that declares a cursor for the query select max(o_totalprice) from
-- orders, opens the cursor, fetches the results into a numeric variable, closes the cursor,
-- and returns the value fetched from the query

execute immediate $$
declare 
    v_prc number;
    v_cur cursor for select max(o_totalprice) from orders;
begin
    open v_cur;
    fetch v_cur into v_prc;
    close v_cur;
    return v_prc;
end;
$$


-- Exercise 15-2
-- Write a script that uses a counter-based for loop to iterate over the range 1 to 100.
-- Break out of the loop after the 60th iteration.

execute immediate $$
begin 
    for n in 1 to 100 do 
        if (n > 60) then 
            return n;
        end if;
    end for;
end;
$$

-- Exercise 15-3
-- Write a script that declares an exception with number –20200 and the string 'The
-- sky is falling!', raises the exception, catches it, and reraises it.

execute immediate $$
declare 
    e_my_exception exception(-20200, 'The sky is falling'); 
    begin 
        raise e_my_exception;
    exception 
        when e_my_exception then 
            raise;
end;
$$

-- Exercise 15-4
-- Write a script that uses a cursor-based for loop to iterate through all n_name values in
-- the Nation table. Break out of the loop when 'EGYPT' is retrieved.

execute immediate $$
declare 
    v_cur cursor for select n_name from nation;
begin
    for rec in v_cur do 
        if (rec.n_name = 'EGYPT') then 
            return rec.n_name;
        end if;
    end for;
end;
$$
