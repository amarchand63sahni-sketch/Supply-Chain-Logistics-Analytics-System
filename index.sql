/*=========================================================
 Supply Chain & Logistics Analytics System
 Index Script
=========================================================*/

USE supply_chain_db;

/*=========================================================
Customer Name
=========================================================*/
CREATE INDEX idx_customer_name
ON customer(customer_name);

/*=========================================================
Product Name
=========================================================*/
CREATE INDEX idx_product_name
ON products(product_name);

/*=========================================================
Supplier Name
=========================================================*/
CREATE INDEX idx_supplier_name
ON suppliers(supplier_name);

/*=========================================================
Warehouse Name
=========================================================*/
CREATE INDEX idx_warehouse_name
ON warehouses(warehouse_name);

/*=========================================================
Order Date
=========================================================*/
CREATE INDEX idx_order_date
ON orders(order_date);

/*=========================================================
Customer ID (Orders)
=========================================================*/
CREATE INDEX idx_orders_customer
ON orders(customer_id);

/*=========================================================
Product ID (Order Items)
=========================================================*/
CREATE INDEX idx_orderitems_product
ON order_items(product_id);

/*=========================================================
Order ID (Order Items)
=========================================================*/
CREATE INDEX idx_orderitems_order
ON order_items(order_id);

/*=========================================================
Payment Status
=========================================================*/
CREATE INDEX idx_payment_status
ON payments(payment_status);

/*=========================================================
Inventory Product
=========================================================*/
CREATE INDEX idx_inventory_product
ON inventory(product_id);

/*=========================================================
Inventory Warehouse
=========================================================*/
CREATE INDEX idx_inventory_warehouse
ON inventory(warehouse_id);

/*=========================================================
Driver Name
=========================================================*/
CREATE INDEX idx_driver_name
ON drivers(driver_name);

/*=========================================================
Route (Composite Index)
=========================================================*/
CREATE INDEX idx_route
ON routes(source_city, destination_city);