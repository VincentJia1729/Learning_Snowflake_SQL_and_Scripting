use database learning_sql;
use schema learning_sql.public;
-- 12/2/26
-- 6.0 Data Generation, Conversion, and Manipulation
-- 6.1 Working with Character Data
-- creating a string literal is a simple matter of enclosing your string in single quotes
select
    'here is my string';
-- You can concatenate using "||" or the "concat()" function
    -- version 1
select
    'string 1' || ' and ' || 'string 2';
    -- version 2
select
    concat('string 1', ' and ', 'string 2');
-- You can use "char()" to get a character's ASCII value for symbols which don't appear on your keyboard
select
    concat('I spent ', char(8364), '357 in Paris');
    -- You can apply lower, upper, and proper case to strings
    -- str is the table alias.
    -- val is the column name.
select
    upper(str.val),
    lower(str.val),
    initcap(str.val)
from
    (
        values('which case is best?')
    ) as str(val);
    -- There exists a function to reverse strings
select
    reverse('?siht daer uoy nac');
    -- You can trim blank spaces from both ends of a string
select
    ltrim(str.val),
    rtrim(str.val),
    trim(str.val)
from
    (
        values
            ('    abc    ')
    ) as str(val);
    -- The length() function can be used to show that "ltrim()" and "strim()" are actually working
select
    length(ltrim(str.val)) as str1_len,
    length(rtrim(str.val)) as str2_len,
    length(trim(str.val)) as str3_len
from
    (
        values
            ('    abc    ')
    ) as str(val);
-- If you don't want certain characters to appear in string, you can use the "translate()" function to replace them with an empty string
select
    translate ('(857)-234-5678', '()-', '');
    -- You can see that "translate()" is case-sensitive
select
    translate('AxByCz', 'ABC', 'XYZ');
-- Searching and Extracting
    -- To find the positon of a substring within a string, you can use the position() function which returns the position at which a substring is found.
    -- If the substring isn't found, position() returns 0
    -- Additionally, you can specify an optional substring starting position if you don't want the search to start at the first character
select
    position('here', str.val) as pos1,
    position ('here', str.val, 10) as pos2,
    position ('nowhere', str.val) as pos3,
from
    (
        values('here, there, and everywhere')
    ) as str(val);
    -- If you only want part of a string, you can use the substr() function,
    -- which takes a string, a starting position, and an optional number of characters
select
    substr(str.val, 1, 10) as start_of_string,
    substr(str.val, 11) as rest_of_string
from
    (
        values('beginning ending')
    ) as str(val);
-- You can use the "position()" function as a parameter to the "substr()" function to determine the starting position
select
    substr(str.val, position('every', str.val))
from
    (
        values('here, there, and everywhere')
    ) as str(val);
-- The "position()" function returns the value 18
    -- Ths substring function then returns all characters starting at position 18
select
    position('every', str.val)
from
    (
        values('here, there, and everywhere')
    ) as str(val);
    -- Snowflake also has several functions that return a "boolean" value rather than a numeric position, which can be useful for filter conditions
select
    str.val,
from
    (
        values('here, there, and everywhere')
    ) as str(val)
where
    startswith(str.val, 'here');
    -- This SQL query checks whether a string begins with the word 'here' and returns the string only if the condition is true.
select
    str.val,
from
    (
        values('here, there, and everywhere')
    ) as str(val)
where
    endswith(str.val, 'where');
    -- This SQL query uses the ENDSWITH() function to check whether a string ends with a specified substring.
select
    str.val
from
    (
        values
            ('here, there, and everywhere')
    ) as str(val)
where
    contains(str.val, 'there');
-- 6.2 Working with Numeric Data
    -- Generating numeric data is fairly straight forward, you can type a number, retrieve a number from a column in a table,
    -- or use any of the arithmetic operators, +, - , * , / to perform calcuations
select
    10 as radius,
    2 * 3.14 * 10 as circumference;
    -- You can also use parentheses to dictate calculation precedence
select
    (3 * 6) - (10 / 2);
-- Numeric functions
select
    10 as radius,
    2 * 3.14 * 10 as circumference,
    3.14 * power(10, 2) as area;
-- There is also a built in pi() function
select
    10 as radius,
    2 * pi() * 10 as circumference,
    pi() * power(10, 2) as area;
-- There is also the standard modulo function "mod()"
select
    mod(70, 9);
-- We also have the standard "sign()" and "abs()" functions
select
    sign(-7.52),
    abs(-7.52);
-- When dealing with non-integer values, we have options to
    -- truncate the decimal point "trunc()"
    -- round to the nearest specified decimal point "round()"
    -- round to the nearest lower integer "floor()"
    -- round to the nearest higher integer "ceil()"
select
    trunc(6.49),
    round(6.49, 1),
    floor(6.49),
    ceil(6.49);
    -- Numeric Conversion
    -- If you need to convert a string to a number, there are several strategies
    -- Explicit conversion: You specify the string to be converted to a number
    -- Implicit conversion: This is also known as coercion. Snowflake automatically sees the need for conersion and attempts to do so.
select
    123.45 as real_num
union
select
    '678.90' as real_num;
-- In this case, Snowflake does an automatic implicit conversion
select
    123.45 as real_num
union
select
    'AAA.BB' as real_num;
    -- in the above example, the implicit conversion fails.
    -- Rather than leaving it up to Snowflake, you can explicitly request a data conversion using one of the following
    -- The cast() function
    -- The cast operator "::"
    -- A specific conversion function such as to_decimal()
    -- Here's an example using all three options to convert a string into a decimal value of type "number(7,2)"
select
    cast(str.val as number(7, 2)) as cast_val,
    str.val::number(7, 2) as cast_opr_val,
    to_decimal(str.val, 7, 2) as to_dec_val
from
values('15873.26') as str(val);
-- If str.val includes any non-numeric characters, all three conversions would fail
select
    cast(str.val as number(7, 2)) as cast_val,
    str.val::number(7, 2) as cast_opr_val,
    to_decimal(str.val, 7, 2) as to_dec_val
from
values('$15873.26') as str(val);
    -- To avoid this issue, we can use the "formatting string" feature of "to_decimal()"
select
    to_decimal(str.val, '$99999.99', 7, 2) as to_dec_val
from
    (
        values('$15873.26')
    ) as str(val);
-- If you want to test the conversion of a string before actually doing so, you can use the
    -- "try_to_decimal()" function, which returns "Null" if the conversion fails but does not return an error
select
    try_to_decimal(str.val, '$99999.99', 7, 2) as good,
    try_to_decimal(str.val, '999.9', 4, 2) as bad,
from
    (
        values
            ('$12345.67')
    ) as str(val);
-- TRY_TO_DECIMAL(string, format, precision, scale)
    -- Number Generation
    -- You can generate numbers using the "generator()" function
    -- The "generator()" function is a table function
    -- In Snowflake SQL, a table function is a function that returns a set of rows and columns (a table) rather than a single value.
select
    random()
from
    table(generator(rowcount => 5));
    -- if you want a sequence of numbers, rather than a random set, you can use the "seq1()" function
select
    seq1()
from
    table(generator(rowcount => 5));
select
    to_date(
        '01/' || to_char(seq1() + 1) || '/2023',
        'DD/MM/YYYY'
    ) as first_of_month
from
    table(generator(rowcount => 12));
    -- Working with Temporal Data
    -- You can always specify a formatting string to tell Snowflake how to interpret your date or timestamp literal
select
    to_timestamp(
        '04-NOV-2022 18:48:56',
        'DD-MON-YYYY HH24:MI:SS'
    ) as now;
    --2022-11-04 18:48:56.000
    -- Notice how the output format is the Snowflake default, and not what the format you specified for the input
    show parameters like 'timestamp_out%';
-- You can alter the output format to what you prefer
    alter session
set
    timestamp_output_format = 'MM/DD/YYYY HH12:MI:SS AM TZH';
select
    current_timestamp;
--- Date and Timestamp Generation
    -- Instead of using implicit conversion, you can use explicit generation
select
    date_from_parts(2023, 3, 15) as my_date,
    time_from_parts(10, 22, 47) as my_time;
-- There is also a "timestamp from parts" function "timestamp_from_parts()"
select
    timestamp_from_parts(
        date_from_parts(2023, 3, 15),
        time_from_parts(10, 22, 47)
    ) as my_timestamp;
    -- date_from_parts() allows 0 or negative numbers for month or day, allowing you to go backwards in time
select
    date_from_parts(2024, seq1() + 2, 0) as month_end
from
    table(generator(rowcount => 12));
-- Manipulating Dates and Timestamps
    -- Temporal functions that return dates
    -- For example, the "date_trunc()" function can allow you to return the beginning of the month, quarter, or year associated with that date
select
    date_trunc('YEAR', dt.val) as start_of_year,
    date_trunc('MONTH', dt.val) as start_of_month,
    date_trunc('QUARTER', dt.val) as start_of_quarter,
from
    (
        values
            (to_date('26-MAY-2023', 'DD-MON-YYYY'))
    ) as dt(val);
    -- While date_trunc() will move a date value backward, there are other occasioins where you want to move forward
    -- You can use the "dateadd()" function to increment date, month, year, hour or minute
select
    dateadd(month, 1, to_date('01-JAN-2024', 'DD-MON-YYYY')) as date1,
    dateadd(month, 1, to_date('15-JAN-2024', 'DD-MON-YYYY')) as date2,
    dateadd(month, 1, to_date('31-JAN-2024', 'DD-MON-YYYY')) as date3;
select
    dateadd(year, -1, to_date('29-FEB-2024', 'DD-MON-YYYY')) as new_date;
-- Temporal functions that return strings
    -- If you need to extract the name of a month or the day of the week, you can use the dayname() and monthname() functions
select
    dayname(current_date),
    monthname(current_date);
-- Temporal functions that return numbers
    -- The date_part() function can be used to extract various units of time.
select
    date_part(year, dt.val) as year_num,
    date_part(quarter, dt.val) as qtr_num,
    date_part(month, dt.val) as month_num,
    date_part(week, dt.val) as week_num
from
    (
        values(to_date('24-APR-2023', 'DD-MON-YYY'))
    ) as dt(val);
select
    date_part(hour, dt.val) as hour_num,
    date_part(minute, dt.val) as min_num,
    date_part(second, dt.val) as sec_num,
    date_part(nanosecond, dt.val) as nsec_num
from
    (
        values(current_timestamp)
    ) as dt(val);
-- Another function that returns a number is "datediff()" which will return the number of time units between two different date values
select
    datediff(year, dt.val1, dt.val2) as num_years,
    datediff(month, dt.val1, dt.val2) as num_months,
    datediff(day, dt.val1, dt.val2) as num_days,
    datediff(hour, dt.val1, dt.val2) as num_hours
from
    (
        values(
                to_date('12-FEB-2022', 'DD-MON-YYYY'),
                to_date('06-MAR-2023', 'DD-MON-YYYY')
            )
    ) as dt(val1, val2);
-- Notice that datediff() returns an integer, so there can be some rounding
    -- datediff() can also return negative values
select
    datediff(year, dt.val1, dt.val2) as num_years,
    datediff(month, dt.val1, dt.val2) as num_months,
    datediff(day, dt.val1, dt.val2) as num_days,
    datediff(hour, dt.val1, dt.val2) as num_hours
from
    (
        values(
                to_date('06-MAR-2023', 'DD-MON-YYYY'),
                to_date('12-FEB-2022', 'DD-MON-YYYY')
            )
    ) as dt(val1, val2);
    -- Date Conversion
    -- Snowflake provides several different functions used to convert from one data type to another
    -- Instead of using "to_date()", we can use "cast()"
select
    cast('23-SEP-2023' as date) as format1,
    cast('09/23/2023' as date) as format2,
    cast('2023-09-23' as date) as format3;
-- The below will return an error
select
    cast('09-23-2023' as date);
    -- You can use "try_cast()" to attempt conversion without raising an error
select
    try_cast('09-23-2023' as date);
-- The "cast()" function can also be used to convert a string to a number, or to convert from a real number to an integer
select
    cast('123.456' as number(6, 3)),
    cast(123.456 as integer);
-- You can also use "::" instead of cast()
    -- personally I prefer "cast()" because it is more obvious
select
    '09/23/2023'::date date_val,
    '23-SEP-2023'::timestamp tmstmp_val,
    '123.456'::number(6, 3) num_val;