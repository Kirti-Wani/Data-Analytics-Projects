-- DEFAULT CONSTRAINT  - automatically value assign default value 
-- when no values is supplied.
show databases;
use collegedb;
create table customer (
cust_id int primary key,
cust_name varchar (40) not null,
city varchar(20) default 'PUNE');

insert customer (cust_id,cust_name,city)
values (1,'shailesh','delhi');-- test 1

insert customer (cust_id,cust_name,city)
values (2,'kirti','delhi');-- test 2

select * from customer;

-- AUTO INCREMENT : Automatically serial numbers generate 

create table customer_details (
cust_id int primary key auto_increment,
cust_name varchar (40) not null,
city varchar(20) default 'PUNE');

insert customer_details (cust_name,city) values 
('shailesh','delhi'),
('kirti','pune'),
('aditya','mumbai');

select * from customer_details;




