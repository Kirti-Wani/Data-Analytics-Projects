-- LEFT JOIN --
-- RETURNS ALL RECORDS FROM LEFT TABLE AND 
-- MATCHED RECORDS FROM RIGHT TABLE 

USE bankdb;

INSERT INTO Branch(branch_name, city,state,IFSC_Code) 
VALUES('SBI','Nagpur','Telangana','BANK1039');
INSERT INTO Branch(branch_name,city,state,IFSC_Code) 
VALUES('BOB','Pune','Madhya Pradesh','BANK1040');

SELECT * FROM branch;

-- all branch record fetch with customer details

SELECT b.branch_name,b.city,b.state,
	   a.customer_id,a.account_number,a.account_type
FROM branch as b
LEFT JOIN account as a
ON b.branch_id = a.branch_id;

-- all cutomer details with loan details 

INSERT INTO Customer(first_name,last_name,gender,phone,email,address) 
VALUES('Kirti','Wani','Female','9685296429','sneha1@gmail.com','House 1, Bengaluru');
INSERT INTO Customer(first_name,last_name,gender,phone,email,address) 
VALUES('John','Deo','Female','9343411075','vivaan2@gmail.com','House 2, Pune');

select * from Customer;

SELECT c.first_name,c.last_name,c.gender,
	   l.loan_type,l.loan_amount,l.loan_status
FROM Customer as c
LEFT JOIN loan as l
ON c.customer_id = l.customer_id;

-- RIGHT JOIN 
-- RETURNS ALL RECORDS FROM RIGHT TABLE AND 
-- MATCHED RECORDS FROM LEFT TABLE 

-- All Loan details with customer deatils 

SELECT l.loan_type,l.loan_amount,l.loan_status,
	 c.first_name,c.last_name,c.gender
FROM loan as l
RIGHT JOIN customer as c
ON c.customer_id = l.customer_id; 

-- FULL OUTER JOIN
-- All records from both tables + null records 
-- using UNION operator

SELECT b.branch_name,b.city,b.state,
	   a.customer_id,a.account_number,a.account_type
FROM branch as b
LEFT JOIN account as a
ON b.branch_id = a.branch_id
UNION
SELECT b.branch_name,b.city,b.state,
	   a.customer_id,a.account_number,a.account_type
FROM branch as b
RIGHT JOIN account as a
ON b.branch_id = a.branch_id; 

SELECT c.first_name,c.last_name,c.gender,
	   l.loan_type,l.loan_amount,l.loan_status
FROM Customer as c
LEFT JOIN loan as l
ON c.customer_id = l.customer_id
UNION
SELECT c.first_name,c.last_name,c.gender,
	   l.loan_type,l.loan_amount,l.loan_status
FROM Customer as c
RIGHT JOIN loan as l
ON c.customer_id = l.customer_id;

-- MOCK UPTO JOINS ON MONDAY






