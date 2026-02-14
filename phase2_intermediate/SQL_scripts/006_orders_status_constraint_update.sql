PRAGMA foreign_keys = OFF ;

BEGIN ;
--Create table with corrected status column and lower case actioned--
CREATE TABLE new_orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_dates TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'pending'
        CHECK (LOWER(status) IN ('pending','paid','shipped','cancelled','delivered','returned')),
    total_amount INTEGER CHECK (total_amount >= 0),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT
) ;
 -- copy data from the old table to the new table--
INSERT INTO new_orders (
    order_id, 
    customer_id, 
    order_dates, 
    status, 
    total_amount,
     created_at
     )
     SELECT 
     order_id, 
    customer_id, 
    order_dates, 
    LOWER(status), 
    total_amount,
     created_at
     FROM orders ;

 --Drop the old table--

DROP TABLE orders ;

 --Rename the created tables to orders--
 ALTER TABLE new_orders
 RENAME TO orders ;

 COMMIT ;

 PRAGMA foreign_keys = ON