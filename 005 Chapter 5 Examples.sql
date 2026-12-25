use database learning_sql;
use schema learning_sql.public;
-- 12/1/26
-- Creating and Modifying Data
-- Snowflake only has "varchar" for characters
-- e.g. favorite_mote varchar(100)
select
    'here is a string ' as output_string;
select
    'you haven''t reached the end of the string yet ' as output_string;
select
    $$ string with 4 single quotes ''''$$ as output_string;
    -- Snowflake only has a single data type called "number" which will handle any type of numeric data
    -- The values stored in a "number" column can include up to 38 digits with a decimal point (or without)
    -- Snowflake supports 3 types of temporal data
    -- Date. Starts from the year 1582
    -- Time
    -- Timestamp
    -- Timestamps come in 3 flavors
    -- timestamp_ntz
    -- timestamp_ltz
    -- timestamp_tz
    show parameters like 'timez%';
alter session
set
    timezone = 'America/New_York';
show parameters like 'timez%';
select
    current_date,
    current_time,
    current_timestamp;
    -- Snowflake handles mutliple types of date literals
    -- '24-OCT-2022'
    -- '2022-10-24'
    -- '10/24/2022'
    -- the default output parameter is YYYY-MM-DD
    show parameters like 'date_output%';
alter session
set
    date_output_format = 'MM/DD/YYYY';
select
    current_date;
    --- Variant can hold any type of data
    -- this can be useful to hold JSON data
select
    1::variant,
    'abc'::variant,
    current_date::variant;
select
    typeof('this is a character string'::variant);
-- VARCHAR
select
    typeof(false::variant);
-- BOOLEAN
select
    typeof(current_timestamp::variant);
-- TIMESTAMP_LTZ
    -- You can even create an array (but I think this would become confusing)
select
    [123, 'ABC', current_time] as my_array;
    -- You can flatten array (would be surprised if you couldn't)
select
    value
from
    table(flatten(input => [123, 'ABC', current_time]));
    --- Snowflake has "Object" which is just like a dictionary. It stores key-value pairs
select
    { 'new_years': '01/01',
    'independence_day': '07/04',
    'christmas': '12/25' } as my_object;
select
    key,
    value
from
    table(
        flatten(
            { 'new_years': '01/01',
            'independence_day': '07/04',
            'christmas': '12/25' }
        )
    );
-- key value
    -- christmas	"12/25"
    -- independence_day	"07/04"
    -- new_years	"01/01"
    create table person (
        first_name varchar(50),
        last_name varchar(50),
        birth_date date,
        eye_color varchar(10),
        occupation varchar(10),
        children array,
        years_of_education number(2, 0)
    );
insert into
    person (
        first_name,
        last_name,
        birth_date,
        eye_color,
        occupation,
        children,
        years_of_education
    )
values
    (
        'Bob',
        'Smith',
        '22-JAN-2000',
        'blue',
        'teacher',
        null,
        18
    );
insert into
    person (
        first_name,
        last_name,
        birth_date,
        eye_color,
        occupation,
        years_of_education
    )
values
    (
        'Gina',
        'Peters',
        '03-MAR-2001',
        'brown',
        'student',
        12
    );
insert into
    person (
        first_name,
        last_name,
        birth_date,
        eye_color,
        occupation,
        years_of_education
    )
values
    (
        'Tim',
        'Carpenter',
        '09-JUL-2002',
        'green',
        'salesman',
        16
    ),
    (
        'Kathy',
        'Little',
        '29-AUG-2001',
        'blue',
        'professor',
        20
    ),
    (
        'Sam',
        'Jacobs',
        '13-FEB-2003',
        'brown',
        'lawyer',
        18
    );
select
    *
from
    person;
insert
    overwrite into person (
        first_name,
        last_name,
        birth_date,
        eye_color,
        occupation,
        years_of_education
    )
values
    (
        'Bob',
        'Smith',
        '22-JAN-2000',
        'brown',
        'teacher',
        18
    ),
    (
        'Gina',
        'Peters',
        '03-MAR-2001',
        'green',
        'student',
        12
    ),
    (
        'Tim',
        'Carpenter',
        '09-JUL-2002',
        'blue',
        'salesman',
        16
    ),
    (
        'Kathy',
        'Little',
        '29-AUG-2001',
        'brown',
        'professor',
        20
    ),
    (
        'Sam',
        'Jacobs',
        '13-FEB-2003',
        'blue',
        'lawyer',
        18
    );
select
    *
from
    person;
    -- You can use the select statement to insert into a table with Snowflake SQL
insert into
    person (
        first_name,
        last_name,
        birth_date,
        eye_color,
        occupation,
        children,
        years_of_education
    )
select
    'Sharon' as first_name,
    last_name,
    birth_date,
    eye_color,
    'doctor' as occupation,
    ['Sue'::variant, 'Shawn'::variant] as children,
    20 as years_of_education
from
    person
where
    first_name = 'Tim'
    and last_name = 'Carpenter';
select
    *
from
    person;
select
    first_name,
    last_name
from
    person;
delete from
    person
where
    first_name = 'Sam'
    and last_name = 'Jacobs';
select
    *
from
    person;
    -- You can have a cascading DELETE with Snowflake SQL
select
    first_name,
    last_name
from
    person
where
    last_name = 'Smith';
    -- let's assume there is another table called "Employees"
    -- this is an example of a cascading delete
delete from
    person using employee
where
    employee.emp_name = concat(person.first_name, ' ', person.last_name);
update
    person
set
    occupation = 'musician',
    eye_color = 'grey'
where
    first_name = 'Kathy'
    and last_name = 'Little';
insert into
    person (
        first_name,
        last_name,
        birth_date,
        eye_color,
        occupation,
        years_of_education
    )
values
    ('Bob', 'Smith', '22-JAN-2000', 'blue', 'teacher', 18);


create or replace table employee
        (empid number, emp_name varchar(30), mgr_empid number)
       as select *
       from (values 
          (1001, 'Bob Smith', null),
          (1002, 'Susan Jackson', 1001),
          (1003, 'Greg Carpenter', 1001),
          (1004, 'Robert Butler', 1002),
          (1005, 'Kim Josephs', 1003),
          (1006, 'John Tyler', 1004));

update person as p
       set occupation = 'boss'
from employee as e
       where e.emp_name =
        concat(p.first_name, ' ', p.last_name)
        and e.mgr_empid is null;

select
    *
from
    person;

update person as p
       set p.years_of_education = e.empid - 1000
       from employee as e
where e.empid < 1003;
-- You never want to Multijoin because it does not make business sense

select first_name, last_name, years_of_education
       from person;

alter session set error_on_nondeterministic_update=true;
update person as p
       set p.years_of_education = e.empid - 1000
       from employee as e
       where e.empid < 1003;
-- the above correctly throws an error

create table person_refresh as
       select *
       from (values 
        ('Bob','Smith','no','22-JAN-2000','blue','manager'),
        ('Gina','Peters','no','03-MAR-2001','brown','student'),
        ('Tim','Carpenter','no','09-JUL-2002','green','salesman'),
        ('Carl','Langford','no','16-JUN-2001','blue','tailor'),
        ('Sharon','Carpenter','yes',null,null,null),
        ('Kathy','Little','yes',null,null,null))
       as hr_list (fname, lname, remove, dob, eyes, profession);

select * from person_refresh;

select first_name, last_name, birth_date, 
         eye_color, occupation
       from person;

merge into person as p
using person_refresh as pr
on p.first_name = pr.fname 
         and p.last_name = pr.lname
when matched and pr.remove = 'yes' then delete
when matched then update set p.birth_date = pr.dob,
p.eye_color = pr.eyes, 
         p.occupation = pr.profession
when not matched then insert
        (first_name, last_name, birth_date, eye_color, occupation)
       values (pr.fname, pr.lname, pr.dob,
         pr.eyes, pr.profession);
-- it's nice to know this functionality exists

select first_name, last_name, birth_date,
         eye_color, occupation
       from person;