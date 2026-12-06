-- 1. Daily compliance for all 28 days
SELECT
    order_date,
    COUNT(delivery_minutes) AS delivered_orders,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(delivery_minutes),
        2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY order_date
ORDER BY order_date;

-- 2. Compare compliance in the first 7 days and the last 7 days
SELECT
    'First 7 days' AS period,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(delivery_minutes),
        2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
  AND order_date BETWEEN '2026-10-05' AND '2026-10-11'

UNION ALL

SELECT
    'Last 7 days' AS period,
    ROUND(
        SUM(within_sla) * 100.0 / COUNT(delivery_minutes),
        2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
  AND order_date BETWEEN '2026-10-26' AND '2026-11-01'
ORDER BY period;