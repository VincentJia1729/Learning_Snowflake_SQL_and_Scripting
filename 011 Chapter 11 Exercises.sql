use database learning_sql;
use schema learning_sql.public;
-- Chapter 11 Exercises
-- Exercise 11-1
-- Generate a unit of work to transfer $50 from account 123 to account 789. You will
-- need to insert two rows into the transactions table and update two rows in the
-- account table. Use the following table definitions/data:
--                  Account:
-- account_id avail_balance last_activity_date
-- ---------- ------------- ------------------
-- 123        500           2023-07-10 20:53:27
-- 789        75            2023-06-22 15:18:35
--                  Transactions:
-- txn_id txn_date    account_id  txn_type_cd amount
-- ------ ----------- ----------- ----------- --------
-- 1001   2023-05-15  123         C           500
-- 1002   2023-06-01  789         C           75
-- Use txn_type_cd = 'C' to indicate a credit (addition), and txn_type_cd = 'D' to
-- indicate a debit (subtraction).
begin transaction;
insert into
    transactions (
        txn_id,
        txn_date,
        account_id,
        txn_type_cd,
        amount
    )
values
    (1003, current_timestamp(), 123, 'D', 50);
insert into
    transactions (
        txn_id,
        txn_date,
        account_id,
        txn_type_cd,
        amount
    )
values
    (1004, current_timestamp(), 789, 'C', 50);
update
    account
set
    avail_balance = avail_balance - 50,
    last_activity_date = current_timestamp()
where
    account_id = 123;
update
    account
set
    avail_balance = avail_balance + 50,
    last_activity_date = current_timestamp()
where
    account_id = 789;
commit;

select * from account;
select * from transactions;