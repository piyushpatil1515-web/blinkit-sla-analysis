-- (a1) Overall compliance using the official rule: 10 minutes or less.
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2)
       AS overall_compliance_pct
FROM orders;

-- (a2) Overall compliance if only deliveries strictly under 10 minutes count.
SELECT ROUND(
    COUNT(*) * 100.0 / (SELECT COUNT(delivery_minutes) FROM orders),
    2
) AS strictly_under_10_pct
FROM orders
WHERE delivery_minutes < 10;

-- (b1) Compliance by city.
SELECT s.city,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2)
           AS compliance_pct
FROM orders AS o
INNER JOIN dark_stores AS s ON o.store_id = s.store_id
GROUP BY s.city
ORDER BY compliance_pct;

-- (b2) Compliance by cluster.
SELECT s.city, s.cluster,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2)
           AS compliance_pct
FROM orders AS o
INNER JOIN dark_stores AS s ON o.store_id = s.store_id
GROUP BY s.city, s.cluster
ORDER BY compliance_pct;

-- (c) Compliance by hour band.
SELECT h.band,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2)
           AS compliance_pct
FROM orders AS o
INNER JOIN hour_bands AS h
    ON STRFTIME('%H', o.order_ts) = h.hour_text
GROUP BY h.band
ORDER BY compliance_pct;

-- (d) Show categories with more than 1,000 delivered orders.
SELECT category,
       COUNT(delivery_minutes) AS delivered_orders,
       ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2)
           AS compliance_pct
FROM orders
GROUP BY category
HAVING COUNT(delivery_minutes) > 1000
ORDER BY compliance_pct;

-- (e) Count orders handled by each store, including stores with zero orders.
SELECT s.store_name,
       COUNT(o.order_id) AS orders_handled
FROM dark_stores AS s
LEFT JOIN orders AS o ON s.store_id = o.store_id
GROUP BY s.store_id, s.store_name
ORDER BY orders_handled, s.store_name;