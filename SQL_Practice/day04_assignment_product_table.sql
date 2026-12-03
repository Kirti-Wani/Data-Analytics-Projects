create database company_db;
use company_db;
CREATE TABLE product (
    product_id        INT AUTO_INCREMENT PRIMARY KEY,
    product_name      VARCHAR(100) NOT NULL,
    brand             VARCHAR(50)  NOT NULL,
    category          VARCHAR(50)  NOT NULL,
    product_no        VARCHAR(30)  UNIQUE,
    price             DECIMAL(10,2) NOT NULL,
    quantity          INT DEFAULT 0,
    discount          DECIMAL(5,2) DEFAULT 0.00,
    manufacture_date  DATE,
    expiry_date       DATE,
    supplier_name     VARCHAR(100),
    status            VARCHAR(20) DEFAULT 'Available'
);
INSERT INTO product
(product_name, brand, category, product_no, price, quantity, discount, manufacture_date, expiry_date, supplier_name, status)
VALUES
('Wireless Mouse', 'Logitech', 'Electronics', 'PRD-1001', 799.00, 50, 5.00, '2025-01-10', NULL, 'Tech Distributors', 'Available'),
('Bluetooth Speaker', 'boAt', 'Electronics', 'PRD-1002', 1999.00, 30, 10.00, '2025-02-15', NULL, 'Sound Supply Co', 'Available'),
('Basmati Rice 5kg', 'India Gate', 'Grocery', 'PRD-1003', 650.00, 100, 0.00, '2025-03-01', '2026-03-01', 'Agro Traders', 'Available'),
('Almond Milk 1L', 'Epigamia', 'Beverages', 'PRD-1004', 180.00, 0, 0.00, '2025-04-05', '2025-10-05', 'Fresh Foods Ltd', 'Out of Stock'),
('Notebook A4', 'Classmate', 'Stationery', 'PRD-1005', 60.00, 200, 2.50, '2025-01-20', NULL, 'Paper World', 'Available');

select * from product;