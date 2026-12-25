use database learning_sql;
use schema learning_sql.public;
-- Exercise 10-1
-- Add a column named order_status to the following query that will use a case
-- expression to return the value 'order now' if the ps_availqty value is less than 100,
-- 'order soon' if the ps_availqty value is between 101 and 1000, and 'plenty in
-- stock' otherwise:
SELECT
    ps_partkey,
    ps_suppkey,
    ps_availqty,
    CASE
        WHEN ps_availqty <= 100 THEN 'order now'
        WHEN ps_availqty >= 101
        AND ps_availqty <= 1000 THEN 'order soon'
        ELSE 'plenty in stock'
    END AS order_status
FROM
    partsupp
WHERE
    ps_partkey BETWEEN 148300
    AND 148450;
-- Exercise 10-2
    --     Rewrite the following query to use a searched case expression instead of a simple case
    -- expression:
    -- PUBLIC>select o_orderdate, o_custkey,
    --          case o_orderstatus
    --            when 'P' then 'Partial'
    --            when 'F' then 'Filled'
    --            when 'O' then 'Open'
    --          end status
    --        from orders
    --        where o_orderkey > 5999500;
SELECT
    o_orderdate,
    o_custkey,
    CASE
        WHEN o_orderstatus = 'P' THEN 'Partial'
        WHEN o_orderstatus = 'F' THEN 'Filled'
        WHEN o_orderstatus = 'O' THEN 'Open'
    END AS status
FROM
    orders
WHERE
    o_orderkey > 5999500;
    -- Exercise 10-3
    -- The following query returns the number of suppliers in each region:
    -- PUBLIC>select r_name, count(*)
    --        from nation n
    --        inner join region r on r.r_regionkey = n.n_regionkey
    --        inner join supplier s on s.s_nationkey = n.n_nationkey
    --        group by r_name;
    -- Modify this query to use case expressions to pivot this data so that it looks as follows

-- | AMERICA | AFRICA | EUROPE | MIDDLE_EAST | ASIA |
-- |---------+--------+--------+-------------+------|
-- |    1532 |   1444 |   1474 |        1491 | 1459 |
-- select
--     r_name,
--     count(*)
-- from
--     nation n
--     inner join region r on r.r_regionkey = n.n_regionkey
--     inner join supplier s on s.s_nationkey = n.n_nationkey
-- group by
--     r_name;
    
SELECT
    COUNT(CASE WHEN r_name = 'AMERICA' THEN 1 END) AS America,
    COUNT(CASE WHEN r_name = 'AFRICA' THEN 1 END) AS Africa,
    COUNT(CASE WHEN r_name = 'EUROPE' THEN 1 END) AS Europe,
    COUNT(CASE WHEN r_name = 'MIDDLE EAST' THEN 1 END) AS Middle_East,
    COUNT(CASE WHEN r_name = 'ASIA' THEN 1 END) AS Asia
FROM nation n
INNER JOIN region r ON r.r_regionkey = n.n_regionkey
INNER JOIN supplier s ON s.s_nationkey = n.n_nationkey;