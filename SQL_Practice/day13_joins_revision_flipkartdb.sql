USE FlipkartDB_NEW;
SHOW tables ;
-- JOINS REVISION -- 
-- 1.  INNER JOIN

-- Display Customer details with order details 

SELECT C.Customer_ID,C.Customer_Name,C.City,
       O.Order_ID ,O.Order_Date,O.Total_Amount,O.Order_Status
FROM customers  C
INNER JOIN 
orders  O 
ON C.Customer_ID = O.Customer_ID;

SELECT P.Product_Name,P.Price,P.Stock_Quantity,
	C.Category_ID,C.Category_Name
FROM products  P
INNER JOIN categories C
ON P.Category_ID = C.Category_ID;

-- 2. LEFT JOIN

SELECT C.Customer_ID,C.Customer_Name,C.City,
       O.Order_ID ,O.Order_Date,O.Total_Amount,O.Order_Status
FROM customers  C
LEFT JOIN 
orders  O 
ON C.Customer_ID = O.Customer_ID;

-- RIGHT JOIN 
SELECT C.Customer_ID,C.Customer_Name,C.City,
       O.Order_ID ,O.Order_Date,O.Total_Amount,O.Order_Status
FROM customers  C
RIGHT JOIN 
orders  O 
ON C.Customer_ID = O.Customer_ID;

-- 3. SELF JOIN 
-- DIAPLAY CUSTOMERS FROM THE SAME CITY 
-- WE NEED TO MAKE A CLONE OF THE SAME CUSTOMER TABLE 

SELECT C1.Customer_ID AS Customer_1,
	   C2.Customer_ID AS Customer_2,
       C1.City
       FROM Customers C1
       INNER JOIN Customers C2
       ON C1.City = C2.City
       WHERE C1.Customer_ID < C2.Customer_ID;

-- CROSS JOIN 
-- GENERATE ALL CUSTOMER AND CATEGORY COMBINATIONS 
SELECT 
	C.Customer_Name,
    CAT.Category_Name
FROM Customers C
CROSS JOIN Categories CAT ;
       





