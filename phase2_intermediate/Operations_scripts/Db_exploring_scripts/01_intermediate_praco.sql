

--Sunday_practice_windows and substring--
--The latest orders made per customer✅--

SELECT 
    c.customer_id,
    c.name,
    MAX(o.order_dates) AS latest_order_dates
FROM customers AS c
JOIN orders AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id,c.name ;


--latest orders for each product ✅--

SELECT 
    p.product_id,
    p.name,
    MAX(o.order_dates) AS latest_order_dates
FROM products AS p
JOIN order_items AS oi
ON p.product_id = oi.product_id
JOIN orders AS o
ON oi.order_id = o.order_id
GROUP BY p.product_id,p.name ;    


--Customers who have never made any order ✅ --

SELECT customer_id,
    name
FROM customers
WHERE NOT EXISTS (
        SELECT customer_id
        FROM orders
        WHERE customers.customer_id = orders.customer_id
)

--products above the average product price--

SELECT product_id,
    price
    FROM products
    WHERE price > (
        SELECT AVG(price)
        FROM products) 


--list suppliers who supply products priced above the average product price ✅--

SELECT  s.supplier_id,
    s.name,
    p.product_id,
    p.price
FROM suppliers AS s
JOIN products AS p
    ON s.supplier_id = p.supplier_id
WHERE p.price > (
        SELECT AVG(price)
        FROM products
) 

--for each supplier bring back the most expensive products  that they supply--


SELECT 
    s.supplier_id,
    s.name AS supplier_name,
    p.name AS product_name,
    p.price AS product_price,
    MAX(p.price) AS highest_price
FROM suppliers AS s
JOIN products AS p
ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_id,s.name,p.name,p.price ;

--SUBSTRING, USING || AS CONCAT LIKE ACTION--

SELECT SUBSTRING(email,4,2) || UPPER(SUBSTRING(email,7,2))
FROM customers 

SELECT SUBSTRING(name,1,instr(email,'@'))
FROM customers 

--USING CASE FOR IF SCENARIOS--

SELECT name,
    CASE
        WHEN price < 20 THEN 'cheap'
        WHEN price BETWEEN 21 AND 99 THEN 'mid'
        WHEN price > 100 THEN 'premium'
    END AS 'label'
FROM products 

 --WINDOWS FUNCTION--

 SELECT o.*,
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_dates DESC)
FROM orders AS o

--USE OF LAG--
SELECT
  customer_id,
  order_id,
  order_date,
  total_amount,

  LAG(total_amount) OVER (
    PARTITION BY customer_id
    ORDER BY order_date
  ) AS prev_amount

FROM orders;

--FOR EACH CUSTOMER,SHOW A RUNNING TOTAL OF ORDER AMOUNT ORDERED BY ORDER DATE ✅--

SELECT o.*,
    SUM(total_amount) OVER(PARTITION BY customer_id ORDER BY order_dates)  AS total_per_client
FROM orders AS o

--FOR THE WHOLE BUSINESS SHOW RUNNING REVENUES OVER TIME--
--when using total amount to calculate the revenues(less accuracy more speed)--

SELECT
    STRFTIME('%Y',order_dates) AS 'year',
    STRFTIME('%m',order_dates) AS 'month',
    total_amount,
    SUM(total_amount) OVER (ORDER BY order_dates) AS running_totals
FROM orders ;

--when using revenue calculated from the order_items table--

WITH revenues AS (
SELECT
    o.order_dates AS order_dates,
    STRFTIME('%Y',o.order_dates) AS year,
    STRFTIME('%m',o.order_dates) AS month,
    o.total_amount AS revenue_as_per_orders,
    SUM(oi.quantity * oi.unit_price) order_totals
FROM orders AS o
JOIN order_items AS oi
ON o.order_id = oi.order_id
GROUP BY o.order_dates,o.total_amount
)
SELECT 
    year,
    month,
    revenue_as_per_orders,
    SUM(order_totals) OVER (ORDER BY  order_dates
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)AS running_totals
FROM revenues ;


SELECT order_id,
    product_id,
    SUM(quantity * unit_price) OVER(ORDER BY order_id) AS rolling_revenues
FROM order_items

--BEHAVIOUR CHANGE DETECTION USING LAG--
--For each customer order compute the previous order date--

SELECT  customer_id,
    LAG(order_dates) OVER(PARTITION BY customer_id) AS previous_order_date
FROM orders 

SELECT order_id,
    julianday(order_dates) -
    julianday(LAG(order_dates) OVER(PARTITION BY customer_id ORDER BY order_dates)) AS previous_date
FROM orders 

--FOR EACH ORDER_ITEM COMPUTE LINE_TOTAL(quantity * price)--

SELECT
     order_id,
     order_items_id,
     quantity,
     unit_price,
    quantity *unit_price AS line_totals
FROM order_items ;



--Inventory health per supplier_Return one row per supplier with:--
--supplier name,number of products,average price--
--most expensive product name (use window rank or correlated subquery)--
--a label like: "SupplierName | products: X | avg: Y" --


WITH per_product AS (
SELECT s.name AS supplier_name,
    s.supplier_id,
    p.name AS product_name,
    COUNT(*) OVER (PARTITION BY p.supplier_id) AS num_of_products,
    AVG(p.price) OVER (PARTITION BY s.supplier_id) AS avg_price,
    ROW_NUMBER() OVER (PARTITION BY s.supplier_id ORDER BY p.price DESC,p.product_id) AS price_ranking
FROM suppliers AS s 
JOIN products AS p
    ON s.supplier_id = p.supplier_id
)
SELECT supplier_name,
    num_of_products,
    avg_price,
    product_name,
    supplier_name || ' | num_of_products:' || num_of_products || '| avg_price:' || ROUND(avg_price,1) AS label
FROM per_product 
WHERE price_ranking = 1
ORDER BY supplier_name
;
 
--customer loyalty story;Return customers with:number of orders,total spend,--
--first order date,last order date--
--days between first and last (julianday diff)--

WITH per_customer AS (
SELECT 
    customer_id,
    COUNT(*) OVER (PARTITION BY customer_id) AS num_of_orders,
    SUM(total_amount) OVER (PARTITION BY customer_id ) AS total_spend,
    MIN(order_dates) OVER (PARTITION BY customer_id) AS first_order_dates,
    MAX(order_dates) OVER (PARTITION BY customer_id) AS last_order_dates
FROM orders 
)
SELECT 
    customer_id,
    num_of_orders,
    total_spend,
    first_order_dates,
    last_order_dates,
    julianday(last_order_dates)-julianday(first_order_dates) AS lead_time_days
FROM per_customer 
GROUP BY customer_id ;


--rank customers by total spend (window rank)--

WITH per_customer AS (
  SELECT
    customer_id,
    SUM(total_amount) AS total_spend
  FROM orders
  GROUP BY customer_id
)
SELECT
  customer_id,
  total_spend,
  DENSE_RANK() OVER (ORDER BY total_spend DESC) AS spend_rank
FROM per_customer
ORDER BY spend_rank;


SELECT  
    c.name AS customer_name,
    o.customer_id,
    o.total_amount,
    RANK() OVER(ORDER BY o.total_amount DESC) AS customer_ranking
FROM orders AS O
join customers AS c
ON o.customer_id = c.customer_id ;

--total orders per supplier in the last 30 days--

SELECT 
    s.supplier_id AS supplier_id,
    s.name AS supplier_name,
    COUNT(DISTINCT o.order_id) AS orders_last_30_days
FROM suppliers AS s
JOIN products AS p
ON s.supplier_id = p.supplier_id
JOIN order_items AS oi
ON p.product_id = oi.product_id
JOIN orders AS o
ON oi.order_id = o.order_id
WHERE datetime(o.order_dates) >= datetime('now', '-30 days')
GROUP BY s.supplier_id, s.name
ORDER BY orders_last_30_days DESC

--alternatively, you can use julianday--

SELECT 
    s.supplier_id AS supplier_id,
    s.name AS supplier_name,
    COUNT(DISTINCT o.order_id) AS orders_last_30_days
FROM suppliers AS s
JOIN products AS p
ON s.supplier_id = p.supplier_id
JOIN order_items AS oi
ON p.product_id = oi.product_id
JOIN orders AS o
ON oi.order_id = o.order_id
WHERE JULIANDAY(o.order_dates) >= JULIANDAY('now')-30 
GROUP BY s.supplier_id, s.name
ORDER BY orders_last_30_days DESC

--Show each order, and how many orders that supplier had in the last 30 days--

WITH supplier_orders_30 AS (
  SELECT
    s.supplier_id,
    COUNT(DISTINCT o.order_id) AS orders_last_30_days
  FROM suppliers s
  JOIN products p ON p.supplier_id = s.supplier_id
  JOIN order_items oi ON oi.product_id = p.product_id
  JOIN orders o ON o.order_id = oi.order_id
  WHERE julianday(o.order_dates) >= julianday('now') - 30
  GROUP BY s.supplier_id
)
SELECT
  s.supplier_id,
  s.name AS supplier_name,
  o.order_id,
  o.order_dates,
  so.orders_last_30_days
FROM suppliers s
JOIN products p ON p.supplier_id = s.supplier_id
JOIN order_items oi ON oi.product_id = p.product_id
JOIN orders o ON o.order_id = oi.order_id
JOIN supplier_orders_30 so ON so.supplier_id = s.supplier_id
WHERE julianday(o.order_dates) >= julianday('now') - 30;



--Calculate average delivery quantity per product--

SELECT 
    p.product_id AS product_id,
    p.name AS product_name,
    AVG(oi.quantity) AS avg_quantity
FROM products AS p
JOIN order_items AS oi
ON p.product_id = oi.product_id
GROUP BY p.product_id, p.name
ORDER BY avg_quantity DESC 


--List products low in stock (<10 units) across all warehouses--

SELECT
    product_id,
    stockqty
FROM inventory
WHERE stockqty < 10 ;


--find suppliers who supplied top 5 most expensive products.--

SELECT 
     s.supplier_id,
     s.name,
     p.price,
     RANK() OVER  AS price_ranking
FROM suppliers AS s
JOIN products AS p
ON s.supplier_id = p.supplier_id
WHERE price_ranking <= 5 
GROUP BY s.supplier_id,s.name,p.price
ORDER BY price_ranking DESC

WITH supplier_ranking AS (
    SELECT 
        s.supplier_id,
        s.name AS supplier_name,
        p.name AS product_name,
        p.price AS product_price,
        RANK() over (ORDER BY p.price DESC) AS price_ranking
    FROM suppliers AS s
    JOIN products AS p
    ON s.supplier_id = p.supplier_id
)
SELECT 
    supplier_id,
    supplier_name, 
    product_name,
    product_price
FROM supplier_ranking
WHERE price_ranking <= 5 ;



--Total stock per warehouse--

SELECT 
    w.warehouse_id,
    w.location,
    SUM(i.stockqty) AS total_stock
FROM warehouses AS w
JOIN inventory AS i
ON w.warehouse_id = i.warehouse_id
GROUP BY w.warehouse_id, w.location
ORDER BY total_stock ;



--Most active supplier (most orders with regard to highest spending in orders).--

SELECT 
    s.supplier_id,
    s.name,
    s.status,
    SUM(o.total_amount) as total_spent
FROM suppliers AS s
JOIN products AS p
ON s.supplier_id = p.supplier_id
JOIN order_items AS oi
ON p.product_id = oi.product_id
JOIN orders AS o
ON oi.order_id = o.order_id
GROUP BY s.supplier_id,s.name,s.status
ORDER BY total_spent DESC;


--Most active supplier (most orders with regard to highest quantity)--

SELECT 
    s.supplier_id,
    s.name,
    s.status,
    SUM(oi.quantity) AS total_quantity
FROM suppliers AS s
JOIN products AS p
ON s.supplier_id = p.supplier_id
JOIN order_items AS oi
ON p.product_id = oi.product_id
GROUP BY s.supplier_id,s.name,s.status
ORDER BY total_quantity DESC;


--Trend: monthly order volume per product.--

SELECT 
    p.product_id,
    p.name,
    STRFTIME('%m',o.order_dates) AS order_month,
    STRFTIME('%Y',o.order_dates) AS order_year,
    SUM(oi.quantity) AS quantity
FROM products AS p
JOIN order_items AS oi
ON p.product_id = oi.product_id
JOIN orders AS o
ON oi.order_id = o.order_id
GROUP BY p.product_id, p.name,order_month,order_year ;


--Identify products that haven’t been ordered in 60 days--

SELECT 
    p.product_id,
    p.name,
    COALESCE(MAX(o.order_dates),'never ordered') AS last_order_dates 
FROM products AS p
LEFT JOIN order_items AS oi
ON p.product_id = oi.product_id
LEFT JOIN orders AS o
ON oi.order_id = o.order_id
GROUP BY p.product_id,p.name
HAVING
    last_order_dates IS NULL or
    last_order_dates < DATE('now','-60 days')
;

--show customers who spent more than the average customer--

SELECT 
    c.name AS customer_name,
    o.total_amount AS total_spent
FROM customers AS c
JOIN orders AS o
ON c.customer_id = o.customer_id
WHERE o.total_amount > (
        SELECT 
            ROUND(AVG(total_amount),2)
        FROM orders)
GROUP BY c.name
ORDER BY total_spent DESC
         ;

--Find out the highest spending customer,find out the customer 
--and list all his orders above average--

SELECT 
    