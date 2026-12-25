use database learning_sql;
use schema learning_sql.public;
-- 12/1/2026
-- Exercise 5-1
-- Write a query that returns the string 'you can't always get what you want'
select
    'you can''t always get what you want';
-- Exercise 5-2
    -- Write a query that returns an array containing the number 985, the string 'hello
    -- there', and the boolean value true.
select
    [985, 'hello there', true];
-- Exercise 5-3
    -- Write a query that uses the array generated in Exercise 5-2 as an input, and then flat
    -- tens the array into three rows.
select
    value
from
    table (flatten (input => [985, 'hello there',true]));
-- Exercise 5-3
    -- Given the following data for the Pet_Owner and Pet tables, write an update statement
    -- that sets the Pet.Owner column to the name of the associated owner in the
    -- Pet_Owner.Owner_Name column:
    -- Pet_Owner                 Pet
    -- +----------+------------+ +--------+----------+----------+-------+
    -- | OWNER_ID | OWNER_NAME | | PET_ID | OWNER_ID | PET_NAME | OWNER |
    -- |----------+------------| +--------+----------+----------+-------+
    -- |        1 | John       | |    101 |        1 | Fluffy   |  NULL |
    -- |        2 | Cindy      | |    102 |        3 | Spot     |  NULL |
    -- |        3 | Laura      | |    103 |        4 | Rover    |  NULL |
    -- |        4 | Mark       | |    104 |     NULL | Rosco    |  NULL |
    -- +----------+------------+ +--------+----------+----------+-------
    create
    or replace table pet_owner (owner_id, owner_name) as
select
    *
from
    (
        values
            (1, 'John'),
            (2, 'Cindy'),
            (3, 'Laura'),
            (4, 'Mark')
    );
create
    or replace table pet (pet_id, owner_id, pet_name, owner) as
select
    *
from
    (
        values
            (101, 1, 'Fluffy', null),
            (102, 3, 'Spot', null),
            (103, 4, 'Rover', null),
            (104, null, 'Rosco', null)
    );

update pet as p
set p.owner = po.owner_name
from pet_owner as po 
where p.owner_id = po.owner_id;

select * from pet;

