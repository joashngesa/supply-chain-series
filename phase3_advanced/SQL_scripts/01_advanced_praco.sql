--Return the top 3 customers by total revenue.--

SELECT
    c.customer_id,
    c.name,
    oi.quantity * oi.unit_price AS total_revenue
FROM customers AS c
JOIN orders AS o
ON c.customer_id = o.customer_id
JOIN order_items AS oi
ON o.order_id = oi.order_id
GROUP BY c.customer_id,c.name
 ;

--checking for duplicates--

SELECT 
    order_id, 
    COUNT (*) 
FROM orders 
GROUP BY order_id
HAVING COUNT(*) > 1 ;

--Checking for multi column duplicates--

SELECT
    order_id, 
    order_dates,
    COUNT(*)
FROM orders
GROUP BY order_id, order_dates
HAVING COUNT(*) > 1 ;

--assuming we are checking for duplication in supplier_id and deleting the duplicate entry--

DELETE FROM suppliers
WHERE rowid NOT IN (
    SELECT MIN(rowid)
    FROM suppliers
    GROUP BY  supplier_id 
)
--alternatively, you can also ;--

DELETE FROM suppliers
WHERE  rowid IN (
        SELECT rowid
        FROM (
            SELECT 
                rowid,
                ROW_NUMBER() OVER (PARTITION BY supplier_id ORDER BY rowid) AS ranking
            FROM suppliers
            WHERE ranking > 1
    )
) ;
--Partition by duplicate key, rank rows inside each group,delete all except the first--














 