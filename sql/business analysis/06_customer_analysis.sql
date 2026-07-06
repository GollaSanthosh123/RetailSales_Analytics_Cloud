SELECT
    customer_id,
    ROUND(SUM(revenue), 2) AS customer_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    SUM(quantity) AS total_units_purchased,
    ROUND(
        SUM(revenue)
        / COUNT(DISTINCT invoice_no),
        2
    ) AS customer_aov
FROM retailsalescleaned
GROUP BY customer_id
ORDER BY customer_revenue DESC
LIMIT 10;