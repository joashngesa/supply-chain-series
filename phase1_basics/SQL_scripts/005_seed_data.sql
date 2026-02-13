PRAGMA foreign_keys = ON ;

--wipe off table contents starting with children table--

DELETE FROM order_items ;
DELETE FROM inventory ;
DELETE FROM orders ;
DELETE FROM products ;
DELETE FROM warehouses ;
DELETE FROM suppliers ;
DELETE FROM customers ;

INSERT INTO customers (customer_id, name, email, phone_num, created_at)
VALUES 
    (101, 'Liam Osei', 'liam.osei@email.com', '+1-780-555-0141', '2025-12-05 09:15:00'),
    (102, 'Amira Khan', 'amira.khan@email.com', '+1-780-555-0199', '2025-12-12 14:22:00'),
    (103, 'Noah Tremblay', 'noah.t@email.com', '+1-403-555-0102', '2026-01-03 11:10:00'),
    (104, 'Sofia Chen', 'sofia.chen@email.com', '+1-587-555-0167', '2026-01-10 16:40:00');

INSERT INTO suppliers (supplier_id, name, country, status)
VALUES 
    (1, 'Prairie Packaging Ltd', 'Canada', 'active'),
    (2, 'Nordic Fasteners AB', 'Sweden', 'active'),
    (3, 'Apex Components Co', 'USA', 'inactive'),
    (4, 'Shenzhen Bright Goods', 'China', 'active');

INSERT INTO warehouses (warehouse_id, location, country)
VALUES 
    (10, 'Edmonton, AB','Canada'),
    (11, 'Calgary, AB','Canada');

INSERT INTO products (product_id, name, category, price, supplier_id)
VALUES
    (1001, 'Corrugated Box - Medium', 'Packaging', 249, 1),
    (1002, 'Stretch Wrap 500m', 'Packaging', 1899, 1),
    (1003, 'Hex Bolt M8 x 40 (pack of 50)', 'Hardware', 1299, 2),
    (1004, 'Nitrile Gloves (box of 100)', 'Safety', 1599, 4),
    (1005, 'Anti-slip Pallet Mats (10 pack)', 'Warehouse', 2199, 3),
    (1006, 'Packing Tape 48mm (6 pack)', 'Packaging', 999, 1);

INSERT INTO orders(order_id, customer_id, order_dates, status, total_amount, created_at)
VALUES
    (5001, 101, '2026-01-05', 'paid',      0, '2026-01-05 10:05:00'),
    (5002, 102, '2026-01-07', 'shipped',   0, '2026-01-07 13:18:00'),
    (5003, 103, '2026-01-12', 'pending',   0, '2026-01-12 09:02:00'),
    (5004, 104, '2026-01-14', 'cancelled', 0, '2026-01-14 18:30:00'); 

INSERT INTO order_items (order_items_id, order_id, product_id, quantity, unit_price)
VALUES
    (9001, 5001, 1001, 10, 249),
    (9002, 5001, 1006,  2, 999),

    (9003, 5002, 1004,  3, 1599),
    (9004, 5002, 1002,  1, 1899),

    (9005, 5003, 1003,  2, 1299),
    (9006, 5003, 1005,  1, 2199),

    (9007, 5004, 1002,  1, 1899);

INSERT INTO inventory (inventory_id, product_id, warehouse_id, stockqty)
VALUES
    (1, 1001, 10, 120),
    (2, 1002, 10, 45),
    (3, 1003, 10, 30),
    (4, 1004, 10, 80),
    (5, 1005, 10, 10),
    (6, 1006, 10, 60),

    (7, 1001, 11, 75),
    (8, 1002, 11, 25),
    (9, 1003, 11, 55),
    (10, 1004, 11, 40),
    (11, 1006, 11, 35);

--total_amount calculated from the orders table to the order_item table--
UPDATE orders
SET total_amount = (
    SELECT 
    COALESCE(SUM(oi.quantity * oi.unit_price),0)
    FROM order_items AS oi
    WHERE oi.order_id = orders.order_id
) ;