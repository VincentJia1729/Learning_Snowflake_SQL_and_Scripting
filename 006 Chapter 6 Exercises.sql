use database learning_sql;
use schema learning_sql.public;

-- 12/6/2026
-- Exercise 6-1
-- Write a query that uses a function to alter the string 'cow it maked dende' by
-- changing all occurrences of c to n, and all occurrences of d to s
select translate('cow it maked dende', 'cd', 'ns');

-- Exercise 6-2
-- Write a query that returns the numbers 1 through 10, one per row
select seq1() + 1
from table(generator(rowcount => 10));
-- Exercise 6-3
-- Write a query that returns the number of days between the dates 01-JAN-2024 and 15-AUG-2025
select datediff(day, '01-JAN-2024', '15-AUG-2025');
-- Exercise 6-4
-- Write a query that sums the numeric year, month, and day for the date 27-SEP-2025
select 
    date_part(year, dt.val) 
    + date_part(month, dt.val)
    + date_part(day, dt.val)
from (values('27-SEP-2025':: date ) as dt(val));


select 
    date_part(year, dt.val) 
from (values('27-SEP-2025':: date ) as dt(val));

select 
    date_part(month, dt.val) 
from (values('27-SEP-2025':: date ) as dt(val));

select 
    date_part(day, dt.val)
from  (values('27-SEP-2025':: date ) as dt(val));