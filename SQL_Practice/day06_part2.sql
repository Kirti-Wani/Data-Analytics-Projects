USE INS_DB;
show tables;
select * from product ;

-- DQL --
-- DATA RETRIVES FROM TABLE --

select * from product ; -- ALL COLUMNS AND ALL RECORDS
select product_name,brand,category,price from product ;-- SELECT SPECIFIC COLUMNS/FIELDS 
select product_name,brand,category,price from product where category = 'Laptop';-- FILTER BASED ON CATEGORY 


