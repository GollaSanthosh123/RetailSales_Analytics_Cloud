CREATE OR REPLACE VIEW vw_customer_summary AS

SELECT
    customer_id,

    COUNT(
        DISTINCT invoice_no
    ) AS total_orders,

    SUM(quantity)
        AS total_units,

    ROUND(
        SUM(revenue),
        2
    ) AS total_revenue,

    ROUND(
        SUM(revenue)
        /
        COUNT(DISTINCT invoice_no),
        2
    ) AS average_order_value,

    MIN(invoice_timestamp)
        AS first_purchase,

    MAX(invoice_timestamp)
        AS latest_purchase

FROM retailsalescleaned

GROUP BY customer_id;