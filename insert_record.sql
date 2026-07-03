/* =====================================================
   Supply Chain & Logistics Analytics System
   Insert Script
   ===================================================== */
   /* =====================================================
   1. CUSTOMER
===================================================== */

INSERT INTO customer (customer_name, phone, email, address, city, state)
VALUES
('Aman Sharma','9876501001','aman@gmail.com','Sector 62','Noida','Uttar Pradesh'),
('Priya Verma','9876501002','priya@gmail.com','Andheri West','Mumbai','Maharashtra'),
('Rahul Gupta','9876501003','rahul@gmail.com','Salt Lake','Kolkata','West Bengal'),
('Neha Singh','9876501004','neha@gmail.com','Indiranagar','Bengaluru','Karnataka'),
('Vikas Kumar','9876501005','vikas@gmail.com','Hazratganj','Lucknow','Uttar Pradesh'),
('Pooja Yadav','9876501006','pooja@gmail.com','Rohini','Delhi','Delhi'),
('Arjun Patel','9876501007','arjun@gmail.com','Navrangpura','Ahmedabad','Gujarat'),
('Sneha Joshi','9876501008','sneha@gmail.com','Baner','Pune','Maharashtra'),
('Karan Mehta','9876501009','karan@gmail.com','Vaishali Nagar','Jaipur','Rajasthan'),
('Anjali Mishra','9876501010','anjali@gmail.com','Bhelupur','Varanasi','Uttar Pradesh');


/* =====================================================
   2. SUPPLIERS
===================================================== */

INSERT INTO suppliers
(supplier_name,phone,email,city,state)
VALUES
('ABC Traders','9811111111','abc@gmail.com','Delhi','Delhi'),
('Sharma Distributors','9811111112','sharma@gmail.com','Jaipur','Rajasthan'),
('Royal Suppliers','9811111113','royal@gmail.com','Lucknow','Uttar Pradesh'),
('Global Enterprises','9811111114','global@gmail.com','Mumbai','Maharashtra'),
('Prime Wholesale','9811111115','prime@gmail.com','Ahmedabad','Gujarat'),
('Sunrise Agencies','9811111116','sunrise@gmail.com','Pune','Maharashtra'),
('Metro Distributors','9811111117','metro@gmail.com','Hyderabad','Telangana'),
('National Suppliers','9811111118','national@gmail.com','Bengaluru','Karnataka'),
('City Trade Hub','9811111119','city@gmail.com','Chandigarh','Chandigarh'),
('Om Enterprises','9811111120','om@gmail.com','Indore','Madhya Pradesh');


/* =====================================================
   3. CATEGORIES
===================================================== */

INSERT INTO categories(category_name)
VALUES
('Electronics'),
('Furniture'),
('Clothing'),
('Groceries'),
('Books'),
('Sports'),
('Toys'),
('Beauty'),
('Home Appliances'),
('Stationery');


/* =====================================================
   4. WAREHOUSES
===================================================== */

INSERT INTO warehouses
(warehouse_name,city,state,capacity)
VALUES
('Central Warehouse','Delhi','Delhi',5000),
('North Storage Hub','Chandigarh','Chandigarh',3500),
('East Distribution Center','Kolkata','West Bengal',4200),
('West Logistics Hub','Mumbai','Maharashtra',6000),
('South Storage Center','Chennai','Tamil Nadu',4500),
('Metro Warehouse','Bengaluru','Karnataka',5500),
('Prime Inventory Hub','Hyderabad','Telangana',4800),
('City Stock Point','Ahmedabad','Gujarat',3900),
('National Warehouse','Lucknow','Uttar Pradesh',5200),
('Express Distribution Hub','Jaipur','Rajasthan',4100);


/* =====================================================
   5. CARRIERS
===================================================== */

INSERT INTO carriers
(carrier_name,contact_number,service_type)
VALUES
('Blue Dart Express','9822201001','Air'),
('DTDC Courier','9822201002','Surface'),
('Delhivery Logistics','9822201003','Express'),
('Ekart Logistics','9822201004','E-commerce'),
('XpressBees','9822201005','Express'),
('India Post','9822201006','Postal'),
('Ecom Express','9822201007','E-commerce'),
('Safe Cargo Movers','9822201008','Road Transport'),
('Speed Logistics','9822201009','Surface'),
('National Freight Services','9822201010','Cargo');


/* =====================================================
   6. ROUTES
===================================================== */

INSERT INTO routes
(source_city,destination_city,distance_km,estimated_time_hours)
VALUES
('Delhi','Mumbai',1420.50,24.0),
('Delhi','Jaipur',281.00,5.5),
('Mumbai','Pune',148.00,3.5),
('Bengaluru','Chennai',346.00,6.5),
('Hyderabad','Bengaluru',570.00,10.0),
('Lucknow','Delhi',555.00,9.5),
('Ahmedabad','Mumbai',525.00,9.0),
('Kolkata','Patna',583.00,10.5),
('Chandigarh','Delhi',260.00,5.0),
('Indore','Ahmedabad',400.00,7.5);
/* ==========================================================
   7. PRODUCTS (Using Stored Procedure)
========================================================== */

CALL add_product('Bluetooth Speaker','Electronics','ABC Traders',2499.00,1.20);

CALL add_product('Wooden Study Table','Furniture','Sharma Distributors',7499.00,18.50);

CALL add_product('Women''s Denim Jacket','Clothing','Royal Suppliers',1899.00,0.80);

CALL add_product('Sunflower Oil 5L','Groceries','Global Enterprises',899.00,5.00);

CALL add_product('Java Programming Book','Books','Prime Wholesale',699.00,0.70);

CALL add_product('Football','Sports','Sunrise Agencies',1199.00,0.45);

CALL add_product('Building Blocks Set','Toys','Metro Distributors',999.00,1.10);

CALL add_product('Shampoo 500ml','Beauty','National Suppliers',449.00,0.55);

CALL add_product('Microwave Oven','Home Appliances','City Trade Hub',8999.00,12.00);

CALL add_product('Ball Pen Pack','Stationery','Om Enterprises',199.00,0.25);



/* ==========================================================
   8. VEHICLES (Using Stored Procedure)
========================================================== */

CALL vehicle_ins('Blue Dart Express','DL01AB1234','Truck',5000.00,'Available');

CALL vehicle_ins('DTDC Courier','RJ14CD5678','Mini Truck',2500.00,'Available');

CALL vehicle_ins('Delhivery Logistics','MH12EF9012','Van',1800.00,'In Transit');

CALL vehicle_ins('Ekart Logistics','KA05GH3456','Pickup',1200.00,'Available');

CALL vehicle_ins('XpressBees','UP32JK7890','Truck',4500.00,'Maintenance');

CALL vehicle_ins('India Post','DL03LM2345','Van',1500.00,'Available');

CALL vehicle_ins('Ecom Express','GJ01NP6789','Mini Truck',3000.00,'In Transit');

CALL vehicle_ins('Safe Cargo Movers','TS09QR1122','Container Truck',8000.00,'Available');

CALL vehicle_ins('Speed Logistics','PB10ST3344','Truck',5500.00,'Available');

CALL vehicle_ins('National Freight Services','MP09UV5566','Trailer',12000.00,'Maintenance');



/* ==========================================================
   9. DRIVERS
========================================================== */

INSERT INTO drivers
(carrier_id,driver_name,phone,license_number,experience_years)
VALUES
((SELECT carrier_id FROM carriers WHERE carrier_name='Blue Dart Express'),'Rahul Sharma','9991111111','DL123456',6),

((SELECT carrier_id FROM carriers WHERE carrier_name='DTDC Courier'),'Amit Kumar','9992222222','RJ234567',8),

((SELECT carrier_id FROM carriers WHERE carrier_name='Delhivery Logistics'),'Vikas Singh','9993333333','MH345678',5),

((SELECT carrier_id FROM carriers WHERE carrier_name='Ekart Logistics'),'Rohit Verma','9994444444','KA456789',10),

((SELECT carrier_id FROM carriers WHERE carrier_name='XpressBees'),'Sandeep Yadav','9995555555','UP567890',7),

((SELECT carrier_id FROM carriers WHERE carrier_name='India Post'),'Manoj Patel','9996666666','DL678901',9),

((SELECT carrier_id FROM carriers WHERE carrier_name='Ecom Express'),'Ajay Mehta','9997777777','GJ789012',4),

((SELECT carrier_id FROM carriers WHERE carrier_name='Safe Cargo Movers'),'Deepak Chauhan','9998888888','TS890123',12),

((SELECT carrier_id FROM carriers WHERE carrier_name='Speed Logistics'),'Nitin Joshi','9999999999','PB901234',6),

((SELECT carrier_id FROM carriers WHERE carrier_name='National Freight Services'),'Arun Mishra','9981111111','MP012345',11);



/* ==========================================================
   10. INVENTORY (Using Stored Procedure)
========================================================== */

CALL inventory_ins('Central Warehouse','Bluetooth Speaker',120,25);

CALL inventory_ins('North Storage Hub','Wooden Study Table',40,10);

CALL inventory_ins('East Distribution Center','Women''s Denim Jacket',180,50);

CALL inventory_ins('West Logistics Hub','Sunflower Oil 5L',300,75);

CALL inventory_ins('South Storage Center','Java Programming Book',90,20);

CALL inventory_ins('Metro Warehouse','Football',110,30);

CALL inventory_ins('Prime Inventory Hub','Building Blocks Set',85,20);

CALL inventory_ins('City Stock Point','Shampoo 500ml',250,60);

CALL inventory_ins('National Warehouse','Microwave Oven',35,8);

CALL inventory_ins('Express Distribution Hub','Ball Pen Pack',500,100);
/* ==========================================================
   11. ORDERS (Using Stored Procedure)
========================================================== */

CALL order_ins('Aman Sharma','2026-07-01','Pending',2499.00);

CALL order_ins('Priya Verma','2026-07-02','Processing',7499.00);

CALL order_ins('Rahul Gupta','2026-07-03','Packed',3798.00);

CALL order_ins('Neha Singh','2026-07-04','Dispatched',2697.00);

CALL order_ins('Vikas Kumar','2026-07-05','In Transit',699.00);

CALL order_ins('Pooja Yadav','2026-07-06','Delivered',2398.00);

CALL order_ins('Arjun Patel','2026-07-07','Cancelled',999.00);

CALL order_ins('Sneha Joshi','2026-07-08','Returned',898.00);

CALL order_ins('Karan Mehta','2026-07-09','Pending',8999.00);

CALL order_ins('Anjali Mishra','2026-07-10','Processing',995.00);



/* ==========================================================
   12. ORDER ITEMS (Using Stored Procedure)
========================================================== */

CALL order_item_ins('Aman Sharma','Bluetooth Speaker',1,2499.00);

CALL order_item_ins('Priya Verma','Wooden Study Table',1,7499.00);

CALL order_item_ins('Rahul Gupta','Women''s Denim Jacket',2,1899.00);

CALL order_item_ins('Neha Singh','Sunflower Oil 5L',3,899.00);

CALL order_item_ins('Vikas Kumar','Java Programming Book',1,699.00);

CALL order_item_ins('Pooja Yadav','Football',2,1199.00);

CALL order_item_ins('Arjun Patel','Building Blocks Set',1,999.00);

CALL order_item_ins('Sneha Joshi','Shampoo 500ml',2,449.00);

CALL order_item_ins('Karan Mehta','Microwave Oven',1,8999.00);

CALL order_item_ins('Anjali Mishra','Ball Pen Pack',5,199.00);



/* ==========================================================
   13. SHIPMENTS (Using Stored Procedure)
========================================================== */

CALL shipment_ins(
'Aman Sharma',
'Central Warehouse',
'Blue Dart Express',
'DL01AB1234',
'Rahul Sharma',
'Delhi',
'Mumbai',
'2026-07-11',
'2026-07-13',
'2026-07-13'
);

CALL shipment_ins(
'Priya Verma',
'North Storage Hub',
'DTDC Courier',
'RJ14CD5678',
'Amit Kumar',
'Delhi',
'Jaipur',
'2026-07-12',
'2026-07-13',
'2026-07-13'
);

CALL shipment_ins(
'Rahul Gupta',
'West Logistics Hub',
'Delhivery Logistics',
'MH12EF9012',
'Vikas Singh',
'Mumbai',
'Pune',
'2026-07-13',
'2026-07-14',
'2026-07-14'
);

CALL shipment_ins(
'Neha Singh',
'Metro Warehouse',
'Ekart Logistics',
'KA05GH3456',
'Rohit Verma',
'Bengaluru',
'Chennai',
'2026-07-14',
'2026-07-15',
'2026-07-15'
);

CALL shipment_ins(
'Vikas Kumar',
'Prime Inventory Hub',
'XpressBees',
'UP32JK7890',
'Sandeep Yadav',
'Hyderabad',
'Bengaluru',
'2026-07-15',
'2026-07-16',
'2026-07-16'
);

CALL shipment_ins(
'Pooja Yadav',
'National Warehouse',
'India Post',
'DL03LM2345',
'Manoj Patel',
'Lucknow',
'Delhi',
'2026-07-16',
'2026-07-17',
'2026-07-17'
);

CALL shipment_ins(
'Arjun Patel',
'City Stock Point',
'Ecom Express',
'GJ01NP6789',
'Ajay Mehta',
'Ahmedabad',
'Mumbai',
'2026-07-17',
'2026-07-18',
'2026-07-18'
);

CALL shipment_ins(
'Sneha Joshi',
'East Distribution Center',
'Safe Cargo Movers',
'TS09QR1122',
'Deepak Chauhan',
'Kolkata',
'Patna',
'2026-07-18',
'2026-07-19',
'2026-07-19'
);

CALL shipment_ins(
'Karan Mehta',
'Express Distribution Hub',
'Speed Logistics',
'PB10ST3344',
'Nitin Joshi',
'Chandigarh',
'Delhi',
'2026-07-19',
'2026-07-20',
'2026-07-20'
);

CALL shipment_ins(
'Anjali Mishra',
'South Storage Center',
'National Freight Services',
'MP09UV5566',
'Arun Mishra',
'Indore',
'Ahmedabad',
'2026-07-20',
'2026-07-21',
'2026-07-21'
);



/* ==========================================================
   14. SHIPMENT ITEMS (Using Stored Procedure)
========================================================== */

CALL shipment_item_ins('Aman Sharma','Bluetooth Speaker',1);

CALL shipment_item_ins('Priya Verma','Wooden Study Table',1);

CALL shipment_item_ins('Rahul Gupta','Women''s Denim Jacket',2);

CALL shipment_item_ins('Neha Singh','Sunflower Oil 5L',3);

CALL shipment_item_ins('Vikas Kumar','Java Programming Book',1);

CALL shipment_item_ins('Pooja Yadav','Football',2);

CALL shipment_item_ins('Arjun Patel','Building Blocks Set',1);

CALL shipment_item_ins('Sneha Joshi','Shampoo 500ml',2);

CALL shipment_item_ins('Karan Mehta','Microwave Oven',1);

CALL shipment_item_ins('Anjali Mishra','Ball Pen Pack',5);
/* ==========================================================
   15. DELIVERY STATUS (Using Stored Procedure)
========================================================== */

CALL delivery_ins('Aman Sharma','Pending','2026-07-11 09:00:00','Delhi Warehouse','Order received');

CALL delivery_ins('Priya Verma','Processing','2026-07-12 10:15:00','Chandigarh Hub','Order is being processed');

CALL delivery_ins('Rahul Gupta','Packed','2026-07-13 11:30:00','Mumbai Hub','Packed successfully');

CALL delivery_ins('Neha Singh','Dispatched','2026-07-14 08:45:00','Bengaluru Warehouse','Shipment dispatched');

CALL delivery_ins('Vikas Kumar','In Transit','2026-07-15 14:20:00','Hyderabad','Vehicle reached transit hub');

CALL delivery_ins('Pooja Yadav','Delivered','2026-07-16 17:30:00','Delhi','Delivered successfully');

CALL delivery_ins('Arjun Patel','Cancelled','2026-07-17 13:15:00','Ahmedabad','Order cancelled by customer');

CALL delivery_ins('Sneha Joshi','Returned','2026-07-18 16:40:00','Patna','Returned to warehouse');

CALL delivery_ins('Karan Mehta','Processing','2026-07-19 09:25:00','Jaipur Warehouse','Preparing shipment');

CALL delivery_ins('Anjali Mishra','Delivered','2026-07-20 18:00:00','Ahmedabad','Delivered successfully');


/* ==========================================================
   16. PAYMENTS (Using Stored Procedure)
========================================================== */

CALL payment_ins('Aman Sharma','2026-07-01','UPI','Paid',2499.00);

CALL payment_ins('Priya Verma','2026-07-02','Credit Card','Paid',7499.00);

CALL payment_ins('Rahul Gupta','2026-07-03','Debit Card','Paid',3798.00);

CALL payment_ins('Neha Singh','2026-07-04','Net Banking','Paid',2697.00);

CALL payment_ins('Vikas Kumar','2026-07-05','Cash','Paid',699.00);

CALL payment_ins('Pooja Yadav','2026-07-06','UPI','Paid',2398.00);

CALL payment_ins('Arjun Patel','2026-07-07','Credit Card','Refunded',999.00);

CALL payment_ins('Sneha Joshi','2026-07-08','Debit Card','Refunded',898.00);

CALL payment_ins('Karan Mehta','2026-07-09','Net Banking','Pending',8999.00);

CALL payment_ins('Anjali Mishra','2026-07-10','UPI','Paid',995.00);


/* ==========================================================
   17. PRODUCT RETURNS (Using Stored Procedure)
========================================================== */

CALL product_return_ins('Aman Sharma','Bluetooth Speaker','2026-07-15','Product damaged','Approved',2499.00);

CALL product_return_ins('Priya Verma','Wooden Study Table','2026-07-16','Wrong product delivered','Requested',7499.00);

CALL product_return_ins('Rahul Gupta','Women''s Denim Jacket','2026-07-17','Size issue','Rejected',3798.00);

CALL product_return_ins('Neha Singh','Sunflower Oil 5L','2026-07-18','Leaking package','Picked Up',2697.00);

CALL product_return_ins('Vikas Kumar','Java Programming Book','2026-07-19','Printing defect','Refunded',699.00);

CALL product_return_ins('Pooja Yadav','Football','2026-07-20','Damaged item','Completed',2398.00);

CALL product_return_ins('Arjun Patel','Building Blocks Set','2026-07-21','Missing parts','Approved',999.00);

CALL product_return_ins('Sneha Joshi','Shampoo 500ml','2026-07-22','Wrong item received','Requested',898.00);

CALL product_return_ins('Karan Mehta','Microwave Oven','2026-07-23','Not working','Refunded',8999.00);

CALL product_return_ins('Anjali Mishra','Ball Pen Pack','2026-07-24','Quality issue','Rejected',995.00);


/* ==========================================================
   18. FUEL LOGS (Using Stored Procedure)
========================================================== */

CALL fuel_log_ins('DL01AB1234','2026-07-01',120.50,12650.00,45230.00);

CALL fuel_log_ins('RJ14CD5678','2026-07-02',85.00,8925.00,38750.00);

CALL fuel_log_ins('MH12EF9012','2026-07-03',65.75,6904.00,52180.00);

CALL fuel_log_ins('KA05GH3456','2026-07-04',48.20,5061.00,28940.00);

CALL fuel_log_ins('UP32JK7890','2026-07-05',140.00,14700.00,63420.00);

CALL fuel_log_ins('DL03LM2345','2026-07-06',72.30,7592.00,41860.00);

CALL fuel_log_ins('GJ01NP6789','2026-07-07',96.40,10122.00,47510.00);

CALL fuel_log_ins('TS09QR1122','2026-07-08',180.00,18900.00,81250.00);

CALL fuel_log_ins('PB10ST3344','2026-07-09',130.25,13676.00,56890.00);

CALL fuel_log_ins('MP09UV5566','2026-07-10',210.80,22134.00,92340.00);


/* ==========================================================
   19. VEHICLE MAINTENANCE (Using Stored Procedure)
========================================================== */

CALL maintenance_ins('DL01AB1234','2026-07-05','Engine Service',5500.00,'Engine oil changed');

CALL maintenance_ins('RJ14CD5678','2026-07-08','Brake Service',3200.00,'Brake pads replaced');

CALL maintenance_ins('MH12EF9012','2026-07-10','Tyre Replacement',18500.00,'Front tyres replaced');

CALL maintenance_ins('KA05GH3456','2026-07-12','Battery Replacement',7800.00,'New battery installed');

CALL maintenance_ins('UP32JK7890','2026-07-15','Wheel Alignment',1200.00,'Alignment completed');

CALL maintenance_ins('DL03LM2345','2026-07-17','AC Service',2600.00,'AC gas refilled');

CALL maintenance_ins('GJ01NP6789','2026-07-19','Clutch Repair',9400.00,'Clutch replaced');

CALL maintenance_ins('TS09QR1122','2026-07-21','Suspension Check',4300.00,'Suspension repaired');

CALL maintenance_ins('PB10ST3344','2026-07-23','General Service',3500.00,'Routine maintenance');

CALL maintenance_ins('MP09UV5566','2026-07-25','Coolant Replacement',1800.00,'Coolant changed');


/* ==========================================================
   20. STOCK MOVEMENTS (Using Stored Procedure)
========================================================== */

CALL inventory_movement_ins('Bluetooth Speaker','Central Warehouse','OUT',1,'2026-07-11',6001,'Customer Order');

CALL inventory_movement_ins('Wooden Study Table','North Storage Hub','OUT',1,'2026-07-12',6002,'Customer Order');

CALL inventory_movement_ins('Women''s Denim Jacket','East Distribution Center','OUT',2,'2026-07-13',6003,'Customer Order');

CALL inventory_movement_ins('Sunflower Oil 5L','West Logistics Hub','OUT',3,'2026-07-14',6004,'Customer Order');

CALL inventory_movement_ins('Java Programming Book','South Storage Center','OUT',1,'2026-07-15',6005,'Customer Order');

CALL inventory_movement_ins('Football','Metro Warehouse','OUT',2,'2026-07-16',6006,'Customer Order');

CALL inventory_movement_ins('Building Blocks Set','Prime Inventory Hub','OUT',1,'2026-07-17',6007,'Customer Order');

CALL inventory_movement_ins('Shampoo 500ml','City Stock Point','OUT',2,'2026-07-18',6008,'Customer Order');

CALL inventory_movement_ins('Microwave Oven','National Warehouse','OUT',1,'2026-07-19',6009,'Customer Order');

CALL inventory_movement_ins('Ball Pen Pack','Express Distribution Hub','OUT',5,'2026-07-20',6010,'Customer Order');