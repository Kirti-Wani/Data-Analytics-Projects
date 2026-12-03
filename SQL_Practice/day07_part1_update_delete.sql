show databases;
use ins_db;
select * from product;

-- UPDATE --

update product set price = '90000.00'
where product_id = 1;
select * from product;

update product set price = '30000.00' , discount = 20.0
where product_id = 3;
select * from product;

update product set product_name = 'IdeaPad Slim 10' , 
price = '80000.00' ,
supplier_name = 'lenono china' 
where product_id = 8;
select * from product;

-- UPDATE MULTIPLE RECORDS 

select count(*) from product where brand = 'Apple';

UPDATE product
SET price = price * 1.10
WHERE brand = 'Apple';
SET SQL_SAFE_UPDATES =0; -- SAFE UPDATE MODE DISABLE 
select * from product;

-- discount update 10 % (*1.10) or 50 %(*1.50)
UPDATE product
SET discount = discount * 1.10
WHERE supplier_name = 'Mi India';
select * from product WHERE supplier_name = 'Mi India';

select * from product;

-- DELETE -- 

DELETE FROM product WHERE product_id = 5;

delete  from product WHERE supplier_name = 'Mi India';

select * from product WHERE supplier_name = 'Mi India';

delete from product ; -- DELETE ALL RECORDS 

select * from product ;




