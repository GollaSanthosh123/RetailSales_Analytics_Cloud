SELECT
    invoice_year,
    invoice_month,
    ROUND(SUM(revenue), 2) AS monthly_revenue,
    COUNT(DISTINCT invoice_no) AS total_orders,
    SUM(quantity) AS units_sold
FROM retailsalescleaned
GROUP BY
    invoice_year,
    invoice_month
ORDER BY
    invoice_year,
    invoice_month;