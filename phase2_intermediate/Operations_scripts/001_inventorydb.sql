PRAGMA foreign_keys = OFF;
BEGIN;

-- children first
DELETE FROM order_items WHERE order_id BETWEEN 9001 AND 9100;
DELETE FROM orders      WHERE order_id BETWEEN 9001 AND 9100;

DELETE FROM inventory   WHERE product_id BETWEEN 5001 AND 5050
                      OR warehouse_id IN (301,302,303);

-- parents
DELETE FROM products    WHERE product_id BETWEEN 5001 AND 5050;
DELETE FROM customers   WHERE customer_id BETWEEN 1001 AND 1030;
DELETE FROM warehouses  WHERE warehouse_id IN (301,302,303);
DELETE FROM suppliers   WHERE supplier_id BETWEEN 201 AND 210;

COMMIT;
PRAGMA foreign_keys = ON;
