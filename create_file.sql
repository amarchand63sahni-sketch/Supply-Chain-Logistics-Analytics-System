/* =====================================================
   Supply Chain & Logistics Analytics System
   create Script
   ===================================================== */
   /* =====================================================
   create database and use
   ===================================================== */
   Create database supply_chain_db;
   use supply_chain_db;
   
   /* =====================================================
   1. Create customer table
   ===================================================== */
CREATE TABLE customer (
    Cust_id INT PRIMARY KEY AUTO_INCREMENT,
    Customer_name VARCHAR(30) NOT NULL,
    Phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    Address VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(80),
    Created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)  AUTO_INCREMENT=101;

   /* =====================================================
   2. Create Supplier table
   ===================================================== */
	CREATE TABLE suppliers (
    supplier_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    state VARCHAR(50)
)  AUTO_INCREMENT=1100;
 
    /* =====================================================
   3. Create category table
   ===================================================== */
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(30) UNIQUE
)  AUTO_INCREMENT=2001;
   
    /* =====================================================
   4. Create products table
   ===================================================== */   
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INT,
    supplier_id INT,
    unit_price DECIMAL(10 , 2 ) NOT NULL,
    weight_kg DECIMAL(10 , 2 ),
    FOREIGN KEY (category_id)
        REFERENCES categories (category_id),
    FOREIGN KEY (supplier_id)
        REFERENCES suppliers (supplier_id),
    UNIQUE (product_name , category_id , supplier_id)
)  AUTO_INCREMENT=3001;

    /* =====================================================
   5. Create  warehouse table
   ===================================================== */
CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
    warehouse_name VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    state VARCHAR(50),
    capacity INT
)  AUTO_INCREMENT=4001;
   /* =====================================================
   6. Create  Inventory table
   ===================================================== */
CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    warehouse_id INT,
    product_id INT,
    quantity INT NOT NULL check(quantity>=0),
    reorder_level INT,
    FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id),
    FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    UNIQUE (warehouse_id , product_id)
)  AUTO_INCREMENT=5001;
   /* =====================================================
   7. Create  orders table
   ===================================================== */
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE default (current_date()),
    order_status ENUM('Pending', 'Processing', 'Packed', 'Dispatched', 'In Transit', 'Delivered', 'Cancelled', 'Returned'),
    total_amount DECIMAL(12 , 2 ),
    FOREIGN KEY (customer_id)
        REFERENCES customer (cust_id)
)  AUTO_INCREMENT=6001;
   /* =====================================================
   8. Create  order_items table
   ===================================================== */
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL check(quantity>=0),
    unit_price DECIMAL(10 , 2 ) NOT NULL,
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    FOREIGN KEY (product_id)
        REFERENCES products (product_id)
)  AUTO_INCREMENT=7001;

   /* =====================================================
   9. Create  carriers table
   ===================================================== */
CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY AUTO_INCREMENT,
    carrier_name VARCHAR(100),
    contact_number VARCHAR(15),
    service_type VARCHAR(50)
)  AUTO_INCREMENT=8001;
   /* =====================================================
   10. Create  vehicle table
   ===================================================== */
CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    carrier_id INT,
    vehicle_number VARCHAR(20) UNIQUE,
    vehicle_type VARCHAR(50),
    capacity_kg DECIMAL(10 , 2 ),
    status VARCHAR(50),
    FOREIGN KEY (carrier_id)
        REFERENCES carriers (carrier_id)
)  AUTO_INCREMENT=9001;
      /* =====================================================
   11. Create  drivers table
   ===================================================== */
CREATE TABLE drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    carrier_id INT,
    driver_name VARCHAR(100),
    phone VARCHAR(15),
    license_number VARCHAR(50) UNIQUE,
    experience_years INT,
    FOREIGN KEY (carrier_id)
        REFERENCES carriers (carrier_id)
)  AUTO_INCREMENT=10001;
      /* =====================================================
   12. Create  routes table
   ===================================================== */
CREATE TABLE routes (
    route_id INT PRIMARY KEY AUTO_INCREMENT,
    source_city VARCHAR(50),
    destination_city VARCHAR(50),
    distance_km DECIMAL(10 , 2 ),
    estimated_time_hours DECIMAL(5 , 2 )
)  AUTO_INCREMENT=11001;
   
      /* =====================================================
   13. Create  shipments table
   ===================================================== */
CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    warehouse_id INT,
    carrier_id INT,
    vehicle_id INT,
    driver_id INT,
    route_id INT,
    shipment_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id),
    FOREIGN KEY (carrier_id)
        REFERENCES carriers (carrier_id),
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles (vehicle_id),
    FOREIGN KEY (driver_id)
        REFERENCES drivers (driver_id),
    FOREIGN KEY (route_id)
        REFERENCES routes (route_id),
    UNIQUE (order_id , warehouse_id , carrier_id , vehicle_id , driver_id , route_id)
)  AUTO_INCREMENT=12001;
      /* =====================================================
   14. Create  shipments_items table
   ===================================================== */
CREATE TABLE shipment_items (
    shipment_item_id INT PRIMARY KEY AUTO_INCREMENT,
    shipment_id INT,
    product_id INT,
    quantity INT NOT NULL check(quantity>=0),
    FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id),
    FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    UNIQUE (shipment_id , product_id)
)  AUTO_INCREMENT=13001;
      /* =====================================================
   15. Create  Delvery_status table
   ===================================================== */
CREATE TABLE delivery_status (
    status_id INT PRIMARY KEY AUTO_INCREMENT,
    shipment_id INT,
    status_name ENUM('Pending', 'Processing', 'Packed', 'Dispatched', 'In Transit', 'Out for Delivery', 'Delivered', 'Cancelled', 'Returned'),
    status_time DATETIME,
    location VARCHAR(100),
    remarks VARCHAR(255),
    FOREIGN KEY (shipment_id)
        REFERENCES shipments (shipment_id)
)  AUTO_INCREMENT=14001;
      /* =====================================================
   16. Create  paments table
   ===================================================== */
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_date DATE,
    payment_method VARCHAR(50),
    payment_status ENUM('Pending', 'Paid', 'Failed', 'Refunded'),
    amount DECIMAL(12 , 2 ) check(amount>=0),
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
)  AUTO_INCREMENT=15001;
      /* =====================================================
   17. Create  returns table
   ===================================================== */
CREATE TABLE Product_returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    return_date DATE,
    reason VARCHAR(255),
    return_status ENUM('Requested', 'Approved', 'Rejected', 'Picked Up', 'Refunded', 'Completed'),
    refund_amount DECIMAL(10 , 2 ),
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    FOREIGN KEY (product_id)
        REFERENCES products (product_id)
)  AUTO_INCREMENT=16001;
      /* =====================================================
   18. Create  fuel_log table
   ===================================================== */
CREATE TABLE fuel_logs (
    fuel_log_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id INT,
    fuel_date DATE,
    fuel_liters DECIMAL(10 , 2 ),
    fuel_cost DECIMAL(10 , 2 ),
    odometer_reading DECIMAL(10 , 2 ),
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles (vehicle_id)
)  AUTO_INCREMENT=17001;
      /* =====================================================
   19. Create  vehicle_maintence table
   ===================================================== */
CREATE TABLE vehicle_maintenance (
    maintenance_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id INT,
    maintenance_date DATE,
    maintenance_type VARCHAR(100),
    cost DECIMAL(10 , 2 ),
    remarks VARCHAR(255),
    FOREIGN KEY (vehicle_id)
        REFERENCES vehicles (vehicle_id)
)  AUTO_INCREMENT=18001;
      /* =====================================================
   20. Create  stock_moments table
   ===================================================== */
CREATE TABLE stock_movements (
    movement_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    warehouse_id INT,
    movement_type ENUM('IN', 'OUT', 'RETURN', 'TRANSFER'),
    quantity INT NOT NULL,
    movement_date DATE,
    reference_id INT,
    remarks VARCHAR(255),
    FOREIGN KEY (product_id)
        REFERENCES products (product_id),
    FOREIGN KEY (warehouse_id)
        REFERENCES warehouses (warehouse_id)
)  AUTO_INCREMENT=19001;
   