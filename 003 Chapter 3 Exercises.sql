use database learning_sql;
use schema learning_sql.public;
-- Exercise 3-1
-- Fill in the blanks (denoted by  and
-- follow:
-- ) in the query below to obtain the results that
-- PUBLIC>select r.r_name as region_name, n.n_name as nation_name
--        from region as r
--        inner join nation
--          on  = n.n_regionkey
--        where n.n_name like 'A%';
-- +-------------+-------------+
-- | REGION_NAME | NATION_NAME |
-- |-------------+-------------|
-- | AFRICA      | ALGERIA     |
-- | AMERICA     | ARGENTINA   |
-- +-------------+-------------
select
    r.r_name as region_name,
    n.n_name as nation_name
from
    region as r
    inner join nation as n on r.r_regionkey = n.n_regionkey
where
    n.n_name like 'A%';
    -- Exercise 3-2
    -- Given the following data for the Pet_Owner and Pet tables, write a query that returns
    -- the owner_name and pet_name of every owner/pet match (same value for owner_id
    -- column). Don’t include owners with no pets or pets with no owner:
    -- Pet_Owner                  Pet
    -- +----------+------------+  +--------+----------+----------+
    -- | OWNER_ID | OWNER_NAME |  | PET_ID | OWNER_ID | PET_NAME |
    -- |----------+------------|  +--------+----------+----------+
    -- |        1 | John       |  |    101 |        1 | Fluffy   |
    -- |        2 | Cindy      |  |    102 |        3 | Spot     |
    -- |        3 | Laura      |  |    103 |        4 | Rover    |
    -- |        4 | Mark       |  |    104 |     NULL | Rosco    |
    -- +----------+------------+  +--------+----------+----------
    create table pet_owner (owner_id, owner_name) as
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
select
    *
from
    pet_owner;
create table pet (pet_id, owner_id, pet_name) as
select
    *
from
    (
        values
            (101, 1, 'Fluffy'),
            (102, 3, 'Spot'),
            (103, 4, 'Rover'),
            (104, null, 'Rosco')
    );
select
    *
from
    pet;
select
    po.owner_name,
    p.pet_name
from
    pet_owner as po
    inner join pet as p on po.owner_id = p.owner_id;
-- Exercise 3-3
    -- Using the same data set from Exercise 3-2, write a query that returns every pet own
    -- er’s name along with the name of the matching pet if one exists. Results should
    -- include every row from Pet_Owner.

select
    po.owner_name,
    p.pet_name
from
    pet_owner as po
    left join pet as p on po.owner_id = p.owner_id;
    -- Exercise 3-4
    -- Expanding on the owner/pet exercises, let’s say that pets can have zero, one, or two
    -- owners:
    -- Pet_Owner
    -- +----------+------------+
    -- | OWNER_ID | OWNER_NAME |
    -- |----------+------------|
    -- |        1 | John       |
    -- |        2 | Cindy      |
    -- |        3 | Laura      |
    -- |        4 | Mark       |
    -- +----------+------------+
    -- Pet
    -- +--------+-----------+-----------+----------+
    -- | PET_ID | OWNER_ID1 | OWNER_ID2 | PET_NAME |
    -- |--------+-----------+-----------+----------|
    -- |    101 |         1 |      NULL | Fluffy   |
    -- |    102 |         3 |         2 | Spot     |
    -- |    103 |         4 |         1 | Rover    |
    -- |    104 |      NULL |      NULL | Rosco    |
    -- +--------+-----------+-----------+----------+
    -- Return the name of each pet, along with the names of Owner #1 and Owner #2. The
    -- result set should have one row for each pet (4 total). Some of the owner names will be
    -- null
    create table pet_2 (pet_id, owner_id1, owner_id2, pet_name) as
select
    *
from
    (
        values
            (101, 1, null, 'Fluffy'),
            (102, 3, 2, 'Spot'),
            (103, 4, 1, 'Rover'),
            (104, null, null,'Rosco')
    );

select *
from pet_2;

select 
    p.pet_name,
    po1.owner_name as owner_1,
    po2.owner_name as owner_2
from 
    pet_2 as p 
    left join pet_owner as po1 
    on po1.owner_id = p.owner_id1 
    left join pet_owner as po2
    on po2.owner_id = p.owner_id2;