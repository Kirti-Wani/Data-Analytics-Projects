
create database INS_DB;
USE INS_DB;
CREATE TABLE Product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    brand VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    sku VARCHAR(30) UNIQUE,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    quantity INT DEFAULT 0 CHECK (quantity >= 0),
    discount DECIMAL(5,2) DEFAULT 0 CHECK (discount >= 0),
    manufacture_date DATE,
    expiry_date DATE,
    supplier_name VARCHAR(100),
    status VARCHAR(20) DEFAULT 'Available'
        CHECK (status IN ('Available', 'Out of Stock', 'Discontinued')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(255)
);

INSERT INTO product
(product_name, brand, category, sku, price, quantity, discount, manufacture_date, expiry_date, supplier_name, status, description)
VALUES
('iPhone 15','Apple','Mobile','APL-IP15-001',79999.00,25,5.00,'2026-01-10',NULL,'Apple India','Available','Apple iPhone 15 128GB Black'),

('Galaxy S24','Samsung','Mobile','SAM-S24-002',74999.00,30,8.00,'2026-01-15',NULL,'Samsung India','Available','Samsung Galaxy S24 256GB'),

('Redmi Note 14 Pro','Xiaomi','Mobile','XMI-RN14-003',28999.00,50,10.00,'2026-02-01',NULL,'Mi India','Available','Redmi Note 14 Pro 5G'),

('OnePlus 13','OnePlus','Mobile','OP-13-004',64999.00,18,6.00,'2026-01-20',NULL,'OnePlus India','Available','OnePlus 13 256GB'),

('Vivo V40','Vivo','Mobile','VIV-V40-005',32999.00,20,7.00,'2026-02-05',NULL,'Vivo India','Available','Vivo V40 Smartphone'),

('Inspiron 15','Dell','Laptop','DEL-IN15-006',58999.00,12,10.00,'2026-01-18',NULL,'Dell Technologies','Available','Dell Inspiron 15 Laptop'),

('Pavilion 14','HP','Laptop','HP-PAV14-007',62999.00,10,8.00,'2026-01-12',NULL,'HP India','Available','HP Pavilion 14 Intel i5'),

('IdeaPad Slim 5','Lenovo','Laptop','LEN-IPS5-008',55999.00,15,12.00,'2026-01-25',NULL,'Lenovo India','Available','Lenovo IdeaPad Slim 5'),

('Zenbook 14','Asus','Laptop','ASU-ZB14-009',72999.00,8,9.00,'2026-01-30',NULL,'Asus India','Available','Asus Zenbook OLED'),

('MacBook Air M3','Apple','Laptop','APL-MBA3-010',114999.00,7,4.00,'2026-02-10',NULL,'Apple India','Available','MacBook Air M3 13-inch'),

('Bravia 55 Inch','Sony','Television','SNY-TV55-011',68999.00,9,10.00,'2026-01-15',NULL,'Sony India','Available','Sony 55 Inch Smart TV'),

('LG OLED C4','LG','Television','LG-C4-012',129999.00,5,7.00,'2026-01-08',NULL,'LG Electronics','Available','LG OLED Smart TV'),

('Boat Airdopes 181','Boat','Accessories','BOT-181-013',1499.00,100,15.00,'2026-03-01',NULL,'Imagine Marketing','Available','Wireless Earbuds'),

('AirPods Pro 2','Apple','Accessories','APL-APP2-014',24999.00,18,5.00,'2026-02-20',NULL,'Apple India','Available','AirPods Pro Gen 2'),

('JBL Flip 6','JBL','Speaker','JBL-FL6-015',9999.00,25,10.00,'2026-02-02',NULL,'JBL India','Available','Portable Bluetooth Speaker'),

('Nike Air Max','Nike','Footwear','NIK-AMX-016',8999.00,35,12.00,'2026-01-10',NULL,'Nike India','Available','Running Shoes'),

('Adidas Ultraboost','Adidas','Footwear','ADD-UB-017',11999.00,22,10.00,'2026-01-18',NULL,'Adidas India','Available','Sports Shoes'),

('Puma RS-X','Puma','Footwear','PUM-RSX-018',6999.00,28,8.00,'2026-01-25',NULL,'Puma India','Available','Casual Shoes'),

('Levis 511 Jeans','Levis','Clothing','LEV-511-019',2499.00,60,15.00,'2026-02-01',NULL,'Levis India','Available','Slim Fit Jeans'),

('Allen Solly Shirt','Allen Solly','Clothing','ALS-SH20-020',1899.00,45,10.00,'2026-02-05',NULL,'Allen Solly India','Available','Formal Cotton Shirt'),

('Prestige Pressure Cooker','Prestige','Kitchen','PRE-PC-021',3499.00,20,5.00,'2026-01-05',NULL,'Prestige India','Available','5L Pressure Cooker'),

('Philips Mixer Grinder','Philips','Kitchen','PHI-MG-022',4999.00,18,8.00,'2026-01-22',NULL,'Philips India','Available','750W Mixer Grinder'),

('Amul Butter 500g','Amul','Grocery','AMU-BTR-023',285.00,120,2.00,'2026-06-01','2026-12-01','Amul Distributor','Available','Salted Butter'),

('Aashirvaad Atta 10kg','Aashirvaad','Grocery','ASH-ATT-024',569.00,90,3.00,'2026-05-20','2027-05-20','ITC Foods','Available','Whole Wheat Flour'),

('Tata Salt 1kg','Tata','Grocery','TAT-SLT-025',32.00,250,0.00,'2026-06-10','2028-06-10','Tata Consumer','Available','Iodized Salt'),

('Surf Excel Matic 2kg','Surf Excel','Grocery','SUR-026',489.00,150,5.00,'2026-05-15','2028-05-15','HUL India','Available','Front Load Detergent'),

('Maggi Noodles Pack','Nestle','Grocery','NES-027',168.00,300,2.00,'2026-06-10','2027-06-10','Nestle India','Available','Pack of 12 Noodles'),

('Parle-G Biscuits 800g','Parle','Grocery','PAR-028',95.00,250,0.00,'2026-06-05','2027-06-05','Parle Products','Available','Glucose Biscuits'),

('Fortune Sunflower Oil 5L','Fortune','Grocery','FOR-029',899.00,100,4.00,'2026-05-25','2027-05-25','Adani Wilmar','Available','Cooking Oil'),

('Tata Tea Gold 1kg','Tata Tea','Grocery','TAT-030',699.00,80,5.00,'2026-05-30','2027-05-30','Tata Consumer','Available','Premium Tea'),

('Sony WH-CH520 Headphones','Sony','Accessories','SON-031',4499.00,35,10.00,'2026-02-15',NULL,'Sony India','Available','Wireless Bluetooth Headphones'),

('Logitech MX Master 3S','Logitech','Accessories','LOG-032',9999.00,20,8.00,'2026-02-20',NULL,'Logitech India','Available','Wireless Mouse'),

('HP Wireless Keyboard','HP','Accessories','HP-033',1999.00,40,5.00,'2026-03-01',NULL,'HP India','Available','Wireless Keyboard'),

('Canon PIXMA G3010','Canon','Printer','CAN-034',16999.00,10,12.00,'2026-01-25',NULL,'Canon India','Available','All-in-One Ink Tank Printer'),

('Epson EcoTank L3250','Epson','Printer','EPS-035',18999.00,12,10.00,'2026-02-10',NULL,'Epson India','Available','WiFi Color Printer'),

('Mi Smart Watch','Xiaomi','Wearables','XMI-036',4999.00,30,7.00,'2026-03-05',NULL,'Mi India','Available','Fitness Smart Watch'),

('Samsung Galaxy Watch 7','Samsung','Wearables','SAM-037',28999.00,15,5.00,'2026-03-10',NULL,'Samsung India','Available','Galaxy Smart Watch'),

('Apple Watch Series 10','Apple','Wearables','APL-038',45999.00,12,3.00,'2026-03-12',NULL,'Apple India','Available','GPS Smart Watch'),

('Noise ColorFit Pro 6','Noise','Wearables','NOI-039',3999.00,50,10.00,'2026-03-08',NULL,'Noise India','Available','Fitness Smart Watch'),

('Wooden Study Table','Home Centre','Furniture','HOM-040',7999.00,18,15.00,'2026-01-15',NULL,'Home Centre','Available','Engineered Wood Study Table'),

('Office Chair','Green Soul','Furniture','GRE-041',9999.00,15,10.00,'2026-02-01',NULL,'Green Soul','Available','Ergonomic Office Chair'),

('Godrej Steel Almirah','Godrej','Furniture','GOD-042',15999.00,8,8.00,'2026-01-20',NULL,'Godrej Interio','Available','Steel Wardrobe'),

('Nilkamal Plastic Chair','Nilkamal','Furniture','NIL-043',899.00,100,5.00,'2026-02-10',NULL,'Nilkamal Ltd','Available','Plastic Chair'),

('Whirlpool Refrigerator 265L','Whirlpool','Home Appliances','WHI-044',28999.00,10,10.00,'2026-01-12',NULL,'Whirlpool India','Available','Double Door Refrigerator'),

('LG Front Load Washing Machine','LG','Home Appliances','LG-045',37999.00,9,12.00,'2026-02-01',NULL,'LG Electronics','Available','8kg Washing Machine'),

('Voltas 1.5 Ton AC','Voltas','Home Appliances','VOL-046',42999.00,6,15.00,'2026-01-30',NULL,'Voltas Ltd','Available','Split Air Conditioner'),

('Bajaj Ceiling Fan','Bajaj','Home Appliances','BAJ-047',2499.00,40,6.00,'2026-02-15',NULL,'Bajaj Electricals','Available','1200mm Ceiling Fan'),

('Havells Water Heater','Havells','Home Appliances','HAV-048',7499.00,18,8.00,'2026-01-25',NULL,'Havells India','Available','15L Storage Geyser'),

('Dove Shampoo 650ml','Dove','Beauty','DOV-049',499.00,120,5.00,'2026-06-01','2028-06-01','HUL India','Available','Hair Care Shampoo'),

('Nivea Body Lotion 400ml','Nivea','Beauty','NIV-050',399.00,90,4.00,'2026-05-20','2028-05-20','Nivea India','Available','Moisturizing Body Lotion');

select * from product ;

