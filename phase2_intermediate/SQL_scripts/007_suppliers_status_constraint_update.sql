PRAGMA foreign_keys = OFF;
BEGIN;

-- 1) Create the new table with the desired constraint
CREATE TABLE new_suppliers (
  supplier_id INTEGER PRIMARY KEY,
  name TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'active'
    CHECK (status IN ('active','inactive','on_hold'))
);

-- 2) Copy data over
INSERT INTO new_suppliers (supplier_id, name, status)
SELECT supplier_id, name, status
FROM suppliers;

-- 3) Drop old + rename
DROP TABLE suppliers;
ALTER TABLE new_suppliers RENAME TO suppliers;

COMMIT;
PRAGMA foreign_keys = ON;
