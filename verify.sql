-- 1. Count all stores. Expected result: 13
SELECT COUNT(*) AS total_stores
FROM dark_stores;

-- 2. Count the hour-to-band mappings. Expected result: 17
SELECT COUNT(*) AS total_hour_mappings
FROM hour_bands;

-- 3. Count all orders. Expected result: 6000
SELECT COUNT(*) AS total_orders
FROM orders;

-- 4. Count orders by status.
-- Expected results: Cancelled = 384, Delivered = 5616
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY status;