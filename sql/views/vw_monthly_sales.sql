CREATE OR REPLACE VIEW vw_monthly_sales AS

SELECT
    invoice_year,
    invoice_month,

    ROUND(
        SUM(revenue),
        2
    ) AS monthly_revenue,

    COUNT(
        DISTINCT invoice_no
    ) AS total_orders,

    COUNT(
        DISTINCT customer_id
    ) AS active_customers,

    SUM(quantity)
        AS units_sold,

    ROUND(
        SUM(revenue)
        /
        COUNT(DISTINCT invoice_no),
        2
    ) AS average_order_value

FROM retailsalescleaned

GROUP BY
    invoice_year,
    invoice_month;