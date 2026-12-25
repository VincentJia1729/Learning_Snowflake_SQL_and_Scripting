use database learning_sql;
use schema learning_sql.public;
-- Exercise 13-1
select
    table_name,
    row_count
from
    information_schema.tables
where
    row_count > 1000;
-- Exercise 13-2
select
    table_name
from
    snowflake.account_usage.views
group by
    table_name
having
    count(*) > 1;