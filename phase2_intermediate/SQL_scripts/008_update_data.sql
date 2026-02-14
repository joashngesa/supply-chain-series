PRAGMA foreign_keys = ON;

BEGIN;


--------------------------------------------------------------------
-- 1) SUPPLIERS (UPSERT)  -- suppliers has country ✅
--------------------------------------------------------------------
INSERT INTO suppliers (supplier_id, name, country, status)
VALUES
  (201, 'Prairie Industrial Supply Co.', 'Canada', 'active'),
  (202, 'Northern Components Ltd.',      'Canada', 'active'),
  (203, 'Pacific Packaging Group',       'Canada', 'active'),
  (204, 'Evergreen Plastics',            'Canada', 'active'),
  (205, 'Atlas Fasteners',               'Canada', 'active'),
  (206, 'Summit Safety & PPE',           'Canada', 'active'),
  (207, 'BlueRiver Electronics',         'Canada', 'active'),
  (208, 'ForgeWorks Metals',             'Canada', 'active'),
  (209, 'TerraChem Cleaning Systems',    'Canada', 'on_hold'),
  (210, 'Arctic Freight Materials',      'Canada', 'active')
ON CONFLICT(supplier_id) DO UPDATE SET
  name    = excluded.name,
  country = excluded.country,
  status  = excluded.status;

--------------------------------------------------------------------
-- 2) WAREHOUSES (UPSERT)
--------------------------------------------------------------------
INSERT INTO warehouses (warehouse_id, location, country)
VALUES
  (301, 'Edmonton, AB',  'Canada'),
  (302, 'Calgary, AB',   'Canada'),
  (303, 'Vancouver, BC', 'Canada')
ON CONFLICT(warehouse_id) DO UPDATE SET
  location = excluded.location,
  country  = excluded.country;

--------------------------------------------------------------------
-- 3) CUSTOMERS (UPSERT)
--------------------------------------------------------------------
INSERT INTO customers (customer_id, email, name, phone_num, created_at)
VALUES
  (1001,'procurement@northstarretail.ca','NorthStar Retail','+1-780-555-1001','2025-10-02 09:10:00'),
  (1002,'orders@prairiebuild.ca','PrairieBuild Contractors','+1-403-555-1002','2025-10-10 11:42:00'),
  (1003,'buy@everlinefoods.ca','Everline Foods','+1-604-555-1003','2025-10-21 15:05:00'),
  (1004,'purchasing@sunridgeauto.ca','Sunridge Auto Parts','+1-780-555-1004','2025-11-03 10:30:00'),
  (1005,'supply@auroramedical.ca','Aurora Medical','+1-403-555-1005','2025-11-08 08:20:00'),
  (1006,'ops@timbertrailoutdoor.ca','TimberTrail Outdoor','+1-587-555-1006','2025-11-15 14:55:00'),
  (1007,'receiving@canyonwarehousing.ca','Canyon Warehousing','+1-604-555-1007','2025-11-18 16:10:00'),
  (1008,'p2p@ridgefieldenergy.ca','Ridgefield Energy','+1-780-555-1008','2025-11-22 09:00:00'),
  (1009,'orders@glacieroffice.ca','Glacier Office Supplies','+1-403-555-1009','2025-12-01 12:15:00'),
  (1010,'purchasing@lakesidemfg.ca','Lakeside Manufacturing','+1-604-555-1010','2025-12-05 13:45:00'),
  (1011,'orders@ironpeakfab.ca','IronPeak Fabrication','+1-780-555-1011','2025-12-07 10:10:00'),
  (1012,'procurement@meadowgrove.ca','MeadowGrove Co-op','+1-403-555-1012','2025-12-08 11:18:00'),
  (1013,'buy@metroprint.ca','MetroPrint & Packaging','+1-604-555-1013','2025-12-10 09:55:00'),
  (1014,'supply@westwindhvac.ca','WestWind HVAC','+1-780-555-1014','2025-12-12 14:01:00'),
  (1015,'orders@stonebridgeplumbing.ca','StoneBridge Plumbing','+1-403-555-1015','2025-12-15 15:22:00'),
  (1016,'receiving@cedarlogistics.ca','Cedar Logistics','+1-604-555-1016','2025-12-18 08:40:00'),
  (1017,'purchasing@horizonmining.ca','Horizon Mining','+1-780-555-1017','2025-12-20 16:05:00'),
  (1018,'ops@riverbendbrew.ca','Riverbend Brewing','+1-403-555-1018','2025-12-22 10:52:00'),
  (1019,'supply@highlandpharma.ca','Highland Pharma','+1-604-555-1019','2025-12-24 13:11:00'),
  (1020,'p2p@brightlineit.ca','BrightLine IT Services','+1-780-555-1020','2025-12-26 09:35:00'),
  (1021,'orders@polarclean.ca','PolarClean Services','+1-403-555-1021','2025-12-27 12:00:00'),
  (1022,'buy@valleyfresh.ca','ValleyFresh Market','+1-604-555-1022','2025-12-28 17:05:00'),
  (1023,'purchasing@sprucecraft.ca','SpruceCraft Woodworks','+1-780-555-1023','2025-12-29 10:25:00'),
  (1024,'orders@redrocksecurity.ca','RedRock Security','+1-403-555-1024','2025-12-30 14:48:00'),
  (1025,'ops@oceanviewhotels.ca','OceanView Hotels','+1-604-555-1025','2026-01-02 09:05:00'),
  (1026,'procurement@skylineevents.ca','Skyline Events','+1-780-555-1026','2026-01-04 11:33:00'),
  (1027,'buy@granitefitness.ca','Granite Fitness','+1-403-555-1027','2026-01-06 08:58:00'),
  (1028,'orders@vividstudio.ca','Vivid Studio','+1-604-555-1028','2026-01-08 16:12:00'),
  (1029,'purchasing@hollowaylabs.ca','Holloway Labs','+1-780-555-1029','2026-01-10 13:20:00'),
  (1030,'orders@coastallighting.ca','Coastal Lighting','+1-403-555-1030','2026-01-12 10:44:00')
ON CONFLICT(customer_id) DO UPDATE SET
  email      = excluded.email,
  name       = excluded.name,
  phone_num  = excluded.phone_num,
  created_at = excluded.created_at;

--------------------------------------------------------------------
-- 4) PRODUCTS (UPSERT)
--------------------------------------------------------------------
INSERT INTO products (product_id, supplier_id, name, category, price)
VALUES
  (5001,201,'Corrugated Shipping Box - Medium','Packaging',3),
  (5002,201,'Corrugated Shipping Box - Large','Packaging',5),
  (5003,203,'Stretch Wrap Film 18in','Packaging',22),
  (5004,203,'Packing Tape 48mm','Packaging',4),
  (5005,203,'Bubble Wrap Roll 300ft','Packaging',28),
  (5006,202,'Steel Hex Bolt M8 x 30 (100ct)','Fasteners',14),
  (5007,202,'Steel Hex Bolt M10 x 40 (100ct)','Fasteners',18),
  (5008,205,'Nylon Lock Nut M8 (200ct)','Fasteners',12),
  (5009,205,'Wood Screw #8 1-1/4 (500ct)','Fasteners',16),
  (5010,205,'Self-tapping Screw #10 (250ct)','Fasteners',19),
  (5011,208,'Aluminum Sheet 1mm (24x36)','Raw Materials',26),
  (5012,208,'Mild Steel Bar 1in x 48in','Raw Materials',31),
  (5013,208,'Stainless Steel Rod 10mm x 1m','Raw Materials',34),
  (5014,210,'Pallet - Standard 48x40','Logistics',19),
  (5015,210,'Dunnage Air Bags (10ct)','Logistics',29),
  (5016,206,'Safety Gloves - Nitrile (100ct)','PPE',13),
  (5017,206,'Safety Glasses - Anti-fog','PPE',9),
  (5018,206,'Hi-Vis Vest Class 2','PPE',12),
  (5019,206,'Ear Plugs (200 pairs)','PPE',15),
  (5020,206,'Hard Hat - Adjustable','PPE',18),
  (5021,209,'Industrial Degreaser 4L','Cleaning',21),
  (5022,209,'Glass Cleaner 4L','Cleaning',12),
  (5023,209,'Floor Cleaner Concentrate 4L','Cleaning',17),
  (5024,209,'Disinfectant Spray 1L','Cleaning',8),
  (5025,209,'Microfiber Cloth Pack (24ct)','Cleaning',14),
  (5026,207,'Barcode Scanner - USB','Electronics',49),
  (5027,207,'Thermal Label Printer','Electronics',129),
  (5028,207,'RFID Tags (100ct)','Electronics',39),
  (5029,207,'Ethernet Switch 8-port','Electronics',27),
  (5030,207,'Industrial Tablet Stand','Electronics',36),
  (5031,202,'Warehouse Bin - Small','Warehouse Supplies',6),
  (5032,202,'Warehouse Bin - Large','Warehouse Supplies',11),
  (5033,201,'Pallet Wrap Dispenser','Warehouse Supplies',9),
  (5034,203,'Shipping Labels 4x6 (500ct)','Warehouse Supplies',18),
  (5035,201,'Cardboard Dividers (50ct)','Warehouse Supplies',12),
  (5036,204,'Plastic Tote 27L','Warehouse Supplies',13),
  (5037,204,'Plastic Tote Lid 27L','Warehouse Supplies',6),
  (5038,204,'Reusable Container 60L','Warehouse Supplies',22),
  (5039,204,'Spill Containment Tray','Warehouse Supplies',41),
  (5040,204,'Cable Ties 8in (500ct)','Warehouse Supplies',10),
  (5041,210,'Shipping Scale 50kg','Logistics',64),
  (5042,210,'Hand Truck 600lb','Logistics',89),
  (5043,210,'Ratchet Straps (4ct)','Logistics',24),
  (5044,208,'Welding Wire Spool 0.8mm','Raw Materials',33),
  (5045,208,'Grinding Discs 4.5in (10ct)','Raw Materials',16),
  (5046,206,'Respirator Mask Half-Face','PPE',29),
  (5047,206,'Respirator Filters (2ct)','PPE',14),
  (5048,207,'Label Roll 4x6 (6 rolls)','Packaging',27),
  (5049,201,'Void Fill Kraft Paper Roll','Packaging',25),
  (5050,205,'Assorted Washers Kit (500ct)','Fasteners',18)
ON CONFLICT(product_id) DO UPDATE SET
  supplier_id = excluded.supplier_id,
  name        = excluded.name,
  category    = excluded.category,
  price       = excluded.price;

--------------------------------------------------------------------
-- 5) INVENTORY (rebuild for 5001..5050 across warehouses 301..303)
--------------------------------------------------------------------
INSERT INTO inventory (inventory_id, product_id, warehouse_id, stockqty)
WITH RECURSIVE p(n) AS (
  SELECT 0
  UNION ALL
  SELECT n+1 FROM p WHERE n < 49
),
w(warehouse_id) AS (
  SELECT 301 UNION ALL SELECT 302 UNION ALL SELECT 303
)
SELECT
  7000 + (p.n*3) + CASE w.warehouse_id WHEN 301 THEN 1 WHEN 302 THEN 2 ELSE 3 END AS inventory_id,
  5001 + p.n AS product_id,
  w.warehouse_id,
  CASE w.warehouse_id
    WHEN 301 THEN 40 + ((5001+p.n) % 60)
    WHEN 302 THEN 25 + ((5001+p.n) % 50)
    ELSE 15 + ((5001+p.n) % 45)
  END AS stockqty
FROM p
JOIN w
WHERE
  (w.warehouse_id = 301)
  OR (w.warehouse_id = 302 AND (p.n % 2 = 0))
  OR (w.warehouse_id = 303 AND (p.n % 3 = 0));

--------------------------------------------------------------------
-- 6) ORDERS (rebuild order_id 9001..9100)
--    Uses order_dates ✅
--------------------------------------------------------------------
INSERT INTO orders (order_id, customer_id, order_dates, status, total_amount)
WITH RECURSIVE n(x) AS (
  SELECT 1
  UNION ALL
  SELECT x+1 FROM n WHERE x < 100
)
SELECT
  9000 + x AS order_id,
  1000 + (1 + (x % 30)) AS customer_id,
  datetime('2025-12-01', printf('+%d days', x)) AS order_dates,
  CASE
    WHEN (x % 20) = 0 THEN 'cancelled'
    WHEN (x % 5)  = 0 THEN 'pending'
    WHEN (x % 3)  = 0 THEN 'pending'
    ELSE 'delivered'
  END AS status,
  1 AS total_amount
FROM n;

--------------------------------------------------------------------
-- 7) ORDER_ITEMS (rebuild)  -- order_items_id + quantity ✅
--------------------------------------------------------------------
INSERT INTO order_items (order_items_id, order_id, product_id, quantity, unit_price)
WITH RECURSIVE
o(order_id, k) AS (
  SELECT 9001, 1
  UNION ALL
  SELECT order_id + CASE WHEN k=5 THEN 1 ELSE 0 END,
         CASE WHEN k=5 THEN 1 ELSE k+1 END
  FROM o
  WHERE order_id < 9100 OR (order_id = 9100 AND k < 5)
),
limits AS (
  SELECT order_id,
         (1 + (order_id % 5)) AS item_count
  FROM (SELECT DISTINCT order_id FROM o)
),
items AS (
  SELECT o.order_id, o.k
  FROM o
  JOIN limits l ON l.order_id = o.order_id
  WHERE o.k <= l.item_count
)
SELECT
  120000 + ((items.order_id - 9001) * 5) + items.k AS order_items_id,
  items.order_id,
  5001 + ((items.order_id + items.k*7) % 50) AS product_id,
  1 + ((items.order_id + items.k) % 8) AS quantity,
  (
    SELECT
      CASE
        WHEN p.price + (((items.order_id + items.k) % 6) - 2) < 1 THEN 1
        ELSE p.price + (((items.order_id + items.k) % 6) - 2)
      END
    FROM products p
    WHERE p.product_id = 5001 + ((items.order_id + items.k*7) % 50)
  ) AS unit_price
FROM items;

--------------------------------------------------------------------
-- 8) Recalculate total_amount from order_items (quantity ✅)
--------------------------------------------------------------------
UPDATE orders
SET total_amount = (
  SELECT COALESCE(SUM(oi.quantity * oi.unit_price), 0)
  FROM order_items oi
  WHERE oi.order_id = orders.order_id
)
WHERE order_id BETWEEN 9001 AND 9100;

COMMIT;
