USE FlipkartDB_NEW;
-- VIEWS --
-- View is a virtual table

SELECT  * FROM customers;

CREATE VIEW customer_info AS
SELECT Customer_Name,Phone,City
FROM customers;

SELECT * FROM customer_info;

CREATE VIEW product_summary AS
SELECT Product_Name,Price
FROM products;

SELECT * FROM product_summary;

-- INNER JOIN

SELECT C.Customer_ID,
	   C.Customer_Name,
	   C.City,
       O.Order_ID ,
       O.Order_Date,
       O.Total_Amount,
       O.Order_Status
FROM customers  C
INNER JOIN orders  O 
ON C.Customer_ID = O.Customer_ID;

INSERT INTO Customers
(Customer_Name, Email, Phone, City, Gender, Registration_Date)
VALUES
('Kirti Wani','kirti@gmail.com','9876543255','Pune','Male','2026-01-10'),
('John Deo','john@gmail.com','9876543255','Mumbai','Female','2026-01-12');

SELECT C.Customer_ID,
	   C.Customer_Name,
	   C.City,
       O.Order_ID ,
       O.Order_Date,
       O.Total_Amount,
       O.Order_Status
FROM customers  C
INNER JOIN orders  O 
ON C.Customer_ID = O.Customer_ID;

CREATE VIEW customer_order_details as 
SELECT C.Customer_ID,
	   C.Customer_Name,
	   C.City,
       O.Order_ID ,
       O.Order_Date,
       O.Total_Amount,
       O.Order_Status
FROM customers  C
INNER JOIN orders  O 
ON C.Customer_ID = O.Customer_ID;

SELECT  * FROM customer_order_details;

CREATE VIEW product_category_details as 
SELECT  P.Product_Name,
		P.Price,
		P.Stock_Quantity,
	    C.Category_ID,
        C.Category_Name
FROM products  P
INNER JOIN categories C
ON P.Category_ID = C.Category_ID;
SELECT  * FROM product_category_details;



