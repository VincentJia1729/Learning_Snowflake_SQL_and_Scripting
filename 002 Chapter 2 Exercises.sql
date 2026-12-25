use database learning_sql;
use schema learning_sql.public;
-- Exercise 2-1
-- Retrieve the c_name and c_acctbal (account balance) columns from the Customer
-- table, but only for those rows in the Machinery segment (c_mktsegment =
-- 'MACHINERY') and with an account balance greater than 9998.
select 
    c_name,
    c_acctbal
from 
    customer
where 
    c_mktsegment = 'MACHINERY'
    and c_acctbal > 9998; 
-- Exercise 2-2
-- Retrieve the c_name, c_mktsegment (market segment),  and c_acctbal (account bal
-- ance) columns from the Customer table, but only for those rows in either the
-- Machinery or Furniture market segments with an account balance between –1 and 1.
select 
    c_name,
    c_mktsegment,
    c_acctbal
from 
    customer
where 
    c_mktsegment in ('MACHINERY', 'FURNITURE')
    and c_acctbal between -1 and 1;


-- Exercise 2-3
-- Retrieve the c_name, c_mktsegment (market segment),  and c_acctbal (account bal
-- ance) columns from the Customer table, but only for those rows where either the
-- market segment is Machinery and the account balance is 20, or the market segment is
-- Furniture and the account balance is 334.
select 
    c_name,
    c_mktsegment,
    c_acctbal
from 
    customer
where   
    (c_mktsegment = 'MACHINERY' and c_acctbal = 20)
    or (c_mktsegment = 'FURNITURE' and c_acctbal = 334);

    


-- Exercise 2-4
-- Given a table named Balances with the following data:
-- Acct_Num    Acct_Bal
-- 1234        342.22
-- 3498          9.00
-- 3887        (null)
-- 6277         28.33
-- Write a query that retrieves all rows that do not have a value of 9 for the acct_bal
-- column
create table balances
    (acct_num number(10,2), acct_bal number(10,2))
    as select *
    from (values (1234, 342.22),
                (3498, 9.00),
                (3887, null),
                (6277,28.33));


select 
    *
from 
    balances
where 
    acct_bal <> 9 or acct_bal is null;