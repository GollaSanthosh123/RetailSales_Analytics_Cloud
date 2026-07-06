SELECT
    stock_code,
    description,
    SUM(quantity) AS units_sold,
    ROUND(SUM(revenue), 2) AS total_revenue,
    COUNT(DISTINCT invoice_no) AS order_frequency
FROM retailsalescleaned
GROUP BY
    stock_code,
    description
ORDER BY total_revenue DESC
LIMIT 10;