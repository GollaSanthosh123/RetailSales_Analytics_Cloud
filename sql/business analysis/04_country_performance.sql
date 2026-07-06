SELECT
    country,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(
        SUM(revenue)
        / COUNT(DISTINCT invoice_no),
        2
    ) AS average_order_value
FROM retailsalescleaned
GROUP BY country
ORDER BY total_revenue DESC
LIMIT 10;