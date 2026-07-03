/*=========================================================
 Create procedure for products table data insertition
 ==========================================================*/
 delimiter &&
 CREATE PROCEDURE add_product(
			IN product_name_p VARCHAR(100),
			IN category_name_c VARCHAR(100),
			IN supplier_name_s VARCHAR(100),
			IN unit_price_p DECIMAL(10,2),
			IN weight_kg_p DECIMAL(10,2)
)
		BEGIN
				DECLARE category_id_c INT;
				DECLARE supplier_id_s INT;
			SELECT category_id 
			INTO category_id_c 
			FROM categories
			WHERE category_name=category_name_c;
					
				SELECT supplier_id 
				INTO supplier_id_s 
				FROM  suppliers
				WHERE supplier_name = supplier_name_s;
			INSERT INTO products (
					product_name,
					category_id,
					supplier_id,
					unit_price,
					weight_kg)
			VALUES(
				product_name_p,
				category_id_c,
				supplier_id_s,
				unit_price_p,
				weight_kg_p
				);
		END &&
	delimiter ;

  /*=========================================================
 Create procedure for vehicles table data insertition
 ==========================================================*/   
 delimiter &&
 CREATE PROCEDURE vehicle_ins(
			IN carrier_name_c VARCHAR(50),
            IN vehicle_number_v VARCHAR(60),
            IN vehicle_type_v VARCHAR(50),
            IN capicity_kg_v DECIMAL(10,2),
            IN status_v VARCHAR(50)
)
	BEGIN
			DECLARE carrier_id_c INT;
				SELECT carrier_id 
				INTO carrier_id_c 
				FROM carriers
				WHERE carrier_name=carrier_name_c;
            
            INSERT INTO vehicles(
				carrier_id,
				vehicle_number,
				vehicle_type,
				capacity_kg,
				status
                )
            VALUES(
				carrier_id_c,
				vehicle_number_v,
				vehicle_type_v,
				capicity_kg_v,
				status_v
            );
			END &&
		delimiter ;
  /*=========================================================
 Create procedure for Inventory table data insertition
 ==========================================================*/ 
 delimiter &&
 CREATE PROCEDURE  inventory_ins(
			IN warehouse_name_w VARCHAR(100),
            IN product_name_pi VARCHAR(100),
            IN quantity_i INT,
            IN reorder_level_i INT 
			)
	BEGIN
			DECLARE ware_house_id INT;
            DECLARE product_id_ps INT;
		SELECT warehouse_id 
		INTO ware_house_id 
		FROM warehouses 
		WHERE warehouse_name=warehouse_name_w;
            
            SELECT product_id 
            INTO product_id_ps 
            FROM products 
            WHERE product_name=product_name_pi;
            
		INSERT INTO inventory(
            warehouse_id,
            product_id,
            quantity,
            reorder_level
            )
		VALUES(
            ware_house_id,
            product_id_ps,
            quantity_i,
            reorder_level_i
            );
            END &&
	delimiter ;
  /*=========================================================
 Create procedure for orders table data insertition
 ==========================================================*/ 
DELIMITER &&

CREATE PROCEDURE order_ins(
    IN customer_name_c VARCHAR(100),
    IN order_date_o DATE,
    IN order_status_o VARCHAR(20),
    IN total_amount_o DECIMAL(12,2)
)
BEGIN
    DECLARE customer_id_sc INT;
    SELECT cust_id 
    INTO customer_id_sc 
    FROM customer
    WHERE customer_name=customer_name_c;
    INSERT INTO orders (
    customer_id,
    order_date,
    order_status,
    total_amount)
    VALUES(
    customer_id_sc,
    order_date_o,
    order_status_o,
    total_amount_o
    );
END &&

DELIMITER ;

/*=============================================================
Create procedure for order_item table 
===============================================================*/
DELIMITER &&

CREATE PROCEDURE order_item_ins(
    IN customer_name_cs VARCHAR(100),
    IN product_name_pp VARCHAR(100),
    IN quantity_df INT,
    IN unit_price_dd DECIMAL(12,2)
)
BEGIN
    DECLARE order_id_as INT;
    DECLARE product_idd INT;
			SELECT order_id
			INTO order_id_as
			FROM orders
			WHERE customer_id =
			(
				SELECT cust_id
				FROM customer
				WHERE customer_name = customer_name_cs
			)
			ORDER BY order_date DESC, order_id DESC
			LIMIT 1;
	 SELECT product_id
	 INTO product_idd 
	 FROM products
	 WHERE product_name =product_name_pp;
		INSERT INTO order_items (
			order_id,
			product_id,
			quantity,
			unit_price
        )
		VALUES(
			order_id_as,
            product_idd,
            quantity_df,
            unit_price_dd
            );
	END &&

DELIMITER ;

/*=========================================================
 Create procedure for shipments table data insertition
 ==========================================================*/
DELIMITER &&

CREATE PROCEDURE shipment_ins(
    IN customer_name_c VARCHAR(100),
    IN warehouse_name_w VARCHAR(100),
    IN carrier_name_c VARCHAR(100),
    IN vehicle_number_v VARCHAR(20),
    IN driver_name_d VARCHAR(100),
    IN source_city_r VARCHAR(50),
    IN destination_city_r VARCHAR(50),
    IN shipment_date_s DATE,
    IN expected_delivery_date_s DATE,
    IN actual_delivery_date_s DATE
)
BEGIN
    DECLARE order_id_o INT;
    DECLARE warehouse_id_w INT;
    DECLARE carrier_id_cid INT;
    DECLARE vehicle_id_v INT;
    DECLARE driver_id_d INT;
    DECLARE route_id_r INT;

    -- Order ID
	SELECT order_id
	INTO order_id_o
	FROM orders
	WHERE customer_id =
	(
		SELECT cust_id
		FROM customer
		WHERE customer_name = customer_name_c
	)
	ORDER BY order_date DESC, order_id DESC
	LIMIT 1;

    -- Warehouse ID
    SELECT warehouse_id
    INTO warehouse_id_w
    FROM warehouses
    WHERE warehouse_name = warehouse_name_w;

    -- Carrier ID
    SELECT carrier_id
    INTO carrier_id_cid
    FROM carriers
    WHERE carrier_name = carrier_name_c;

    -- Vehicle ID
    SELECT vehicle_id
    INTO vehicle_id_v
    FROM vehicles
    WHERE vehicle_number = vehicle_number_v;

    -- Driver ID
    SELECT driver_id
    INTO driver_id_d
    FROM drivers
    WHERE driver_name = driver_name_d;

    -- Route ID
    SELECT route_id
    INTO route_id_r
    FROM routes
    WHERE source_city = source_city_r
      AND destination_city = destination_city_r;

    INSERT INTO shipments
    (
        order_id,
        warehouse_id,
        carrier_id,
        vehicle_id,
        driver_id,
        route_id,
        shipment_date,
        expected_delivery_date,
        actual_delivery_date
    )
    VALUES
    (
        order_id_o,
        warehouse_id_w,
        carrier_id_cid,
        vehicle_id_v,
        driver_id_d,
        route_id_r,
        shipment_date_s,
        expected_delivery_date_s,
        actual_delivery_date_s
    );

END &&

DELIMITER ;
/*=========================================================
 Create procedure for  shipment_items table data insertition
 ==========================================================*/
delimiter &&
CREATE PROCEDURE shipment_item_ins(
	IN customer_name_ VARCHAR(60),
    IN product_name_ VARCHAR(100),
    IN quantity_ INT
)
BEGIN
	DECLARE shipment_id_s INT;
    DECLARE product_id_ INT;
		SELECT shipment_id 
		INTO shipment_id_s 
		FROM shipments 
		WHERE order_id=(
				SELECT order_id 
				FROM orders 
				WHERE customer_id=(
					SELECT cust_id 
					FROM customer 
					WHERE customer_name=customer_name_)
                     ORDER BY order_date DESC, order_id DESC
					LIMIT 1
                    );
    SELECT product_id 
    INTO product_id_ 
    FROM products 
    WHERE product_name=product_name_;
    
		INSERT INTO shipment_items (
        shipment_id,
        product_id,
        quantity
        )
		VALUES(
        shipment_id_s,
        product_id_,
        quantity_
        );
    END &&
delimiter ;
/*=======================================================================
delivery_status
=======================*============================================*/
DELIMITER &&

CREATE PROCEDURE delivery_ins(
    IN customer_name__ VARCHAR(60),
    IN status_nam VARCHAR(50),
    IN status_tim DATETIME,
    IN location_ VARCHAR(100),
    IN remarks_ VARCHAR(255)
)
BEGIN
    DECLARE shipment_id_ INT;
		SELECT shipment_id
		INTO shipment_id_
		FROM shipments
		WHERE order_id = (
			SELECT order_id
			FROM orders
			WHERE customer_id = (
				SELECT Cust_id
				FROM customer
				WHERE Customer_name = customer_name__
			)ORDER BY order_date DESC, order_id DESC
		LIMIT 1
		);

    INSERT INTO delivery_status(
		shipment_id,
        status_name,
        status_time,
        location,
        remarks
        )
    VALUES(
		shipment_id_,
        status_nam,
        status_tim,
        location_,
        remarks_
        );

END &&
DELIMITER ;
/*=======================================================================
payments
=======================*============================================*/
DELIMITER &&

CREATE PROCEDURE payment_ins(
    IN customer_name_p VARCHAR(60),
    IN payments_date_ DATE,
    IN payment_method_ VARCHAR(50),
    IN payment_status_ VARCHAR(50),
    IN amount_ DECIMAL(10,2)
)
BEGIN
    DECLARE order_id_ INT;
		SELECT order_id
		INTO order_id_
		FROM orders
		WHERE customer_id = (
			SELECT Cust_id
			FROM customer
			WHERE Customer_name = customer_name_p
		)
		ORDER BY order_date DESC, order_id DESC
		LIMIT 1;

    INSERT INTO payments(
		order_id,
		payment_date,
		payment_method,
		payment_status,
		amount
    )
    VALUES(
		order_id_,
		payments_date_,
		payment_method_,
		payment_status_,
		amount_
    );

END &&
DELIMITER ;
/*=======================================================================
product_returns
=======================*============================================*/
delimiter &&
CREATE PROCEDURE product_return_ins(
	 IN cust_name VARCHAR(50),
	 IN pro_duct_name VARCHAR(70),
	 IN return_date_ DATE,
	 IN resoan_ VARCHAR(255),
	 IN return_status_ VARCHAR(50),
	 IN refund_amount_ DECIMAL(10,2)
)
BEGIN
	DECLARE order_i_d INT;
	DECLARE pro_duct_id INT;
		SELECT order_id
		INTO order_i_d
		FROM orders
		WHERE customer_id = (
			SELECT Cust_id
			FROM customer
			WHERE Customer_name = cust_name
		)
		ORDER BY order_date DESC, order_id DESC
		LIMIT 1;
	SELECT product_id 
	INTO pro_duct_id 
	FROM products 
	WHERE product_name=pro_duct_name;
		INSERT INTO product_returns (
			order_id,
            product_id,
            return_date,
            reason,
            return_status,
            refund_amount
            )
		VALUES(
			order_i_d,
            pro_duct_id,
            return_date_,
            resoan_,
            return_status_,
            refund_amount_
            );
END &&
delimiter ;
/*=================================================================================================
fuel_log
====================================================================================================*/
DELIMITER &&

CREATE PROCEDURE fuel_log_ins(
    IN vehicle_number_v VARCHAR(20),
    IN fuel_date_f DATE,
    IN fuel_liters_f DECIMAL(10,2),
    IN fuel_cost_f DECIMAL(10,2),
    IN odometer_reading_f DECIMAL(10,2)
)
BEGIN
    DECLARE vehicle_id_v INT;
		SELECT vehicle_id
		INTO vehicle_id_v
		FROM vehicles
		WHERE vehicle_number = vehicle_number_v;

    INSERT INTO fuel_logs
    (
        vehicle_id,
        fuel_date,
        fuel_liters,
        fuel_cost,
        odometer_reading
    )
    VALUES
    (
        vehicle_id_v,
        fuel_date_f,
        fuel_liters_f,
        fuel_cost_f,
        odometer_reading_f
    );

END &&
DELIMITER ;
/*=========================================================================
Vehicle maintenance
=============================================================================*/
DELIMITER &&

CREATE PROCEDURE maintenance_ins(
    IN vehicle_number_v VARCHAR(20),
    IN maintenance_date_m DATE,
    IN maintenance_type_m VARCHAR(100),
    IN cost_m DECIMAL(10,2),
    IN remarks_m VARCHAR(255)
)
BEGIN
    DECLARE vehicle_id_v INT;

    SELECT vehicle_id
    INTO vehicle_id_v
    FROM vehicles
    WHERE vehicle_number = vehicle_number_v;

    INSERT INTO vehicle_maintenance
    (
        vehicle_id,
        maintenance_date,
        maintenance_type,
        cost,
        remarks
    )
    VALUES
    (
        vehicle_id_v,
        maintenance_date_m,
        maintenance_type_m,
        cost_m,
        remarks_m
    );

END &&
DELIMITER ;
/*===================================================================================
stock_moments
====================================================================================*/
DELIMITER &&

CREATE PROCEDURE inventory_movement_ins(
    IN product_name_p VARCHAR(100),
    IN warehouse_name_w VARCHAR(100),
    IN movement_type_m VARCHAR(20),
    IN quantity_m INT,
    IN movement_date_m DATE,
    IN reference_id_m INT,
    IN remarks_m VARCHAR(255)
)
BEGIN
    DECLARE product_id_p INT;
    DECLARE warehouse_id_w INT;

    SELECT product_id
    INTO product_id_p
    FROM products
    WHERE product_name = product_name_p;

    SELECT warehouse_id
    INTO warehouse_id_w
    FROM warehouses
    WHERE warehouse_name = warehouse_name_w;

    INSERT INTO stock_movements
    (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        movement_date,
        reference_id,
        remarks
    )
    VALUES
    (
        product_id_p,
        warehouse_id_w,
        movement_type_m,
        quantity_m,
        movement_date_m,
        reference_id_m,
        remarks_m
    );

END &&
DELIMITER ;