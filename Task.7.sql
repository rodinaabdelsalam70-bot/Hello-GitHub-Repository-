USE hardware_store;
CREATE OR REPLACE VIEW Total AS
(SELECT c.customer_id , c.name , SUM(o.amount) as Total_revenue FROM customers c
JOIN orders o ON c.customer_id=o.customer_id
GROUP BY c.customer_id , c.name) ;

SELECT * FROM total;
-----------------------------------------------
#Customers with at least 3 orders showing customer name and order count
CREATE OR REPLACE VIEW customers_orders AS
(SELECT c.customer_id, c.name , COUNT(*) AS Total_orders FROM customers c
JOIN orders o ON c.customer_id=o.customer_id
GROUP BY  c.customer_id ,c.name 
HAVING Total_orders>=3);

SELECT * FROM customers_orders;
-----------------------------------------------------
#Average order value per customer showing customer name and average amount
CREATE OR REPLACE VIEW Avg_order_value AS
(SELECT c.customer_id , c.name , AVG(o.amount)AS avg_amount FROM customers c
JOIN orders o ON o.customer_id=c.customer_id
GROUP BY c.customer_id , c.name) ;

SELECT* FROM Avg_order_value;
------------------------------------------------------
#Total revenue by product showing product name and total revenue
CREATE OR REPLACE VIEW revenue_product AS 
(SELECT p.product_id , p.product_name , SUM(o.amount) AS total_revenue FROM products p
JOIN orders o ON p.product_id=o.product_id
GROUP BY p.product_id , p.product_name);

SELECT * FROM  revenue_product;
---------------------------------------------------------
#Total quantity sold by product showing product name and total quantity sold
CREATE or REPLACE VIEW  sold_quantity AS
(SELECT p.product_id , p.product_name ,SUM(o.quantity)AS total_quantity FROM products p
JOIN orders o ON p.product_id=o.product_id
GROUP BY  p.product_id , p.product_name);

SELECT*FROM sold_quantity;
----------------------------------------------------------
#Number of orders per day showing order date and order count 
CREATE or REPLACE VIEW Number_orders AS
(SELECT order_date , COUNT(*)AS num_orders FROM orders 
GROUP BY order_date);

SELECT* FROM Number_orders;
----------------------------------------------------------
#Total sales per day showing order date and daily sales amount
CREATE OR REPLACE VIEW Total_sales AS
(SELECT order_date , SUM(amount)as total_sales FROM orders
GROUP BY order_date) ;

SELECT*FROM Total_sales;
----------------------------------------------------
#Total payments by payment method showing payment method and total collected
CREATE OR REPLACE VIEW Total_payments AS
(SELECT payment_method , SUM(payment_amount)AS  total_collected FROM payments
GROUP BY payment_method);

SELECT * FROM Total_payments;
-----------------------------------------------------
#Total payments per day showing payment date and total payment amount
CREATE OR REPLACE VIEW total_payments_methods AS
(SELECT payment_date, SUM(payment_amount)AS total_amount FROM payments
GROUP BY payment_date);

SELECT*FROM total_payments_methods;
------------------------------------------------------------
#Shipment summary by carrier showing carrier name, shipment count, first shipping date, and last shipping date
CREATE OR REPLACE VIEW Shipment_summary AS 
(SELECT carrier , COUNT(*) as shipment_count , MAX(shipping_date) AS last_shipping_date  , MIN(shipping_date)AS first_shipping_date
FROM shipments GROUP BY carrier);

SELECT * FROM Shipment_summary;
----------------------------------------------------------------------
#Orders with shipping status: order ID, customer name, order date, shipped_status (shipped / not_shipped)
 CREATE OR REPLACE VIEW orders_status AS
(SELECT o.order_id, c.name, o.order_date ,
CASE WHEN s.shipment_id IS NULL THEN 'not_shipped' ELSE 'shipped'
END AS shipped_status
FROM orders o JOIN customers c ON o.customer_id=c.customer_id
LEFT JOIN shipments s ON o.order_id=s.order_id);

SELECT * FROM orders_status;
-----------------------------------------------------------------------
#Product price rank band: product name, price, price_band based on price (budget/standard/premium) 
CREATE OR REPLACE VIEW price_rank AS 
(SELECT product_name , price , CASE 
WHEN price>=500 THEN 'premium'
WHEN price>=100 THEN 'standard'
ELSE 'budget'
END AS price_band
FROM products);

SELECT*FROM  price_rank;



