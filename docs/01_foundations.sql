-- (a) WHERE: Show only the stores in Mumbai.
SELECT store_id, store_name, city
FROM dark_stores
WHERE city = 'Mumbai';

-- (b) DISTINCT: List each cluster name once.
SELECT DISTINCT cluster
FROM dark_stores
ORDER BY cluster;

-- (c) LIKE: Find stores whose names start with Powai.
SELECT store_id, store_name
FROM dark_stores
WHERE store_name LIKE 'Powai%';

-- (d) ORDER BY and LIMIT: Find the 5 slowest delivered orders.
-- If two orders took the same time, show the smaller order ID first.
SELECT order_id, delivery_minutes
FROM orders
WHERE status = 'Delivered'
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;

-- (e) BETWEEN: Find orders that took 11 to 15 minutes, including both ends.
SELECT order_id, delivery_minutes
FROM orders
WHERE delivery_minutes BETWEEN 11 AND 15;

-- (f) IS NULL: Find orders with no recorded delivery time.
SELECT order_id, status, delivery_minutes
FROM orders
WHERE delivery_minutes IS NULL;

-- (g) AS: Calculate how many minutes each delivery was above or below 10.
SELECT order_id,
       delivery_minutes,
       delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered';