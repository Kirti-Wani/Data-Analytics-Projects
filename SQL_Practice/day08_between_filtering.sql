create database employee ;
use employee ;
select * from emp;
-- bring ecxel data into mysql --
-- 1. Save excel file as csv 
-- 2. right click tables in shemas uder database 
-- 3. Table data inport wizard 
-- 4. Give table name ---> next ---> next ---> next ---> finish 

show tables ;
describe emp;
select * from emp ;

-- AND OPERATOR --
-- Return true when both conditions are true 

select * from emp 
where department = 'IT' and 
Monthly_Salary > '50000';

select * from emp 
where Education = 'Postgraduate' and 
Performance_Score < 4;

-- OR OPERATOR -- 
--  Returns true when either of the condition is true 

select * from emp 
where department = 'IT' or
Monthly_Salary > '50000';

select * from emp 
where Education = 'Postgraduate' or
Performance_Score < 4;

-- NOT OPERATOR --
-- excludes/skips/neglects records based on the particular condition 

select * from emp
where not department = 'IT';

-- BETWEEN OPERATOR --
-- Filters records within a range 
-- includes both the values 

select * from emp 
where Monthly_Salary between '60000' and '70000';

select * from emp 
where Years_Experience between 10 and 12 ;

-- IN OPERATOR --
-- shorthand for multiple OR conditions 

select * from emp 
where department in ('HR' , 'IT', 'Sales') ;

select * from emp 
where city in ('Pune' , 'Nashik', 'Mumbai') ;

-- NULL OPERATOY --
-- unkown / no value 

select * from emp
where City is null ;

select * from emp
where Years_Experience is null ;





