-- List all orders placed from Delhi.
select count(city) from orders where city = 'Delhi';

--How many orders have the status Delivered?
select * from orders where status = 'Delivered';

--How many orders have a unit_price greater than 1000?
select count(unit_price) from orders where unit_price > 1000;

--How many orders were placed on or after 1 Feb 2026?
select count(order_date) from orders where order_date >= '2026-02-01';

--List the delivered orders in the Electronics category placed on or after 1 Feb 2026.
select order_id as id from orders where category = 'Electronics' and order_date >= '2026-02-01' and status = 'Delivered';


--What is the total sales amount (quantity * unit_price) across all orders?
select sum(quantity * unit_price) as total from orders;


--Show the top 3 orders by total value (quantity * unit_price). If totals tie, break the tie using order_id.
select quantity * unit_price as total from orders order by total desc, order_id limit 3;


--How many orders have a missing (NULL) city?
select order_id as id , customer_name as name from orders where city is null;


--What percentage of all orders are delivered? Round to 1 decimal place.
SELECT ROUND( 100.0 * COUNT(*) FILTER (WHERE status = 'Delivered') / COUNT(*),1) AS delivered_pct FROM roadmap.orders;

