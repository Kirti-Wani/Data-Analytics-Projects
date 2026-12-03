-- Types of constraints :
-- 1. NOT NULL
-- 2. UNIQUE
-- 3. PRIMARY KEY CONSTRAINT
-- 4. FOREIGN KEY CONSTRAINT
-- 5. CHECK CONSTRAINT
-- 6. DEFAULT CONSTRAINT
-- 7. AUTO INCREMENT 

create database collegedb;
use collegedb;
create table student (
student_id int ,
student_name varchar(50) not null );
describe student;

--  NOT NULL CONSTRAINT 

insert student (student_id ,student_name)
values (1, 'Kirti');
select * from student;
insert student (student_id ,student_name)
values (1, null);
-- student_id can be null student_name cannot be null

-- UNIQUE CONSTRAINT

create table employee 
( id int, 
emp_name varchar(40) , 
email varchar (20) unique);

insert employee ( id,emp_name, email )
value (1,'Kirti','kirti24@gmail.com');

insert employee ( id,emp_name, email )
value (2,'Kirti Wani','kirti24@gmail.com');
-- email cant be duplicate

insert employee ( id,emp_name, email )
value (2,'Ashwini','kirti2453@gmail.com');
-- id and name can be duplicate 

-- PRIMARY KEY CONSTRAINT :
-- uniquely identifies each record 
-- it does not allow null values 

create table department 
(dept_id int primary key , 
dept_name varchar(40));

insert department (dept_id,dept_name)
values (1,'IT');-- TEST 1 : SUCCESS

insert department (dept_id,dept_name)
values (1,'SALES');-- TEST 2 : FAILED

insert department (dept_id,dept_name)
values (2,'SALES');-- TEST 3 : SUCCESS

insert department (dept_id,dept_name)
values (null,'SALES');-- TEST 4 : FAILED

-- FOREIGN KEY CONSTRAINT:
-- Establish (link) relation between two tables 

-- Table 1: Parent Table
create table course (
    course_id int primary key,
    course_name varchar(40) not null
);

-- Table 2: Child Table
create table student_course (
    student_id int primary key,
    student_name varchar(40) not null,
    course_id int,
    age int,
    address varchar(40),
    foreign key (course_id) references course(course_id)
);
describe student_course;

INSERT  course (course_id, course_name)
VALUES
(1, 'Python'),
(2, 'ML'),
(3, 'SQL');

insert student_course (student_id,student_name,course_id,age,address)
values (1,'madhuri',1,30,'pune'),
       (2,'amol',3,40,'Mumbai'); -- test -1

insert student_course (student_id,student_name,course_id,age,address)
values (3,'mayuri',2,30,'nashik'); -- test -2

-- CHECK CONSTRAINT

create table student_age(
    student_id int primary key,
    student_name varchar(40),
    age int check (age >= 18),
    address varchar(40)
);

insert student_age (student_id,student_name,age ,address)
values(1,'rahul',20,'pune'); -- test 1 suceess

insert student_age (student_id,student_name,age ,address)
values(2,'ratan',14,'nashik'); -- test -2 failed

insert student_age (student_id,student_name,age ,address)
values(3,'kirti',34,'delhi'); -- test -2 failed