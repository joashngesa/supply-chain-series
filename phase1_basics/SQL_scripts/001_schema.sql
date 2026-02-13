PRAGMA foreign_keys = ON ;

DROP TABLE IF EXISTS inventory ;
DROP TABLE IF EXISTS order_items ;
DROP TABLE IF EXISTS orders ;
DROP TABLE IF EXISTS products ;
DROP TABLE IF EXISTS warehouses ;
DROP TABLE IF EXISTS suppliers ;
DROP TABLE IF EXISTS customers ;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    email TEXT UNIQUE,
    name TEXT NOT NULL,
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
) ;

CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'active'
        CHECK (status IN ('active','inactive','blocked'))
) ;

CREATE TABLE Warehouses (
    warehouse_id INTEGER PRIMARY KEY,
    location TEXT NOT NULL,
    country TEXT NOT NULL
) ;

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    supplier_id INTEGER NOT NULL,
    name TEXT UNIQUE,
    category TEXT,
    price INTEGER NOT NULL CHECK(price > 0),

    FOREIGN KEY (supplier_id)
        REFERENCES suppliers(supplier_id)
        ON DELETE RESTRICT
) ;

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_dates TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending','paid','shipped','cancelled','returned')),
    total_amount INTEGER CHECK (total_amount > 0),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT
) ;

CREATE TABLE order_items (
    order_items_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER CHECK (quantity > 0),
    unit_price INTEGER CHECK (unit_price > 0),
    created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,


    FOREIGN KEY (order_id) 
        REFERENCES orders(order_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    UNIQUE(order_id, product_id)
        ) ;

CREATE TABLE inventory (
    inventory_id INTEGER PRIMARY KEY,
    product_id INTEGER NOT NULL,
    warehouse_id INTEGER NOT NULL,
    stockqty INTEGER NOT NULL CHECK(stockqty >= 0),

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    FOREIGN KEY (warehouse_id)
        REFERENCES warehouses(warehouse_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    UNIQUE(product_id, warehouse_id)
    ) ;
        



