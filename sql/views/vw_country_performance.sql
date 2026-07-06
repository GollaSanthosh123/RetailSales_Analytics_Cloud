CREATE OR REPLACE VIEW vw_country_performance AS

SELECT
    country,

    ROUND(
        SUM(revenue),
        2
    ) AS total_revenue,

    COUNT(
        DISTINCT invoice_no
    ) AS total_orders,

    COUNT(
        DISTINCT customer_id
    ) AS total_customers,

    SUM(quantity)
        AS units_sold,

    ROUND(
        SUM(revenue)
        /
        COUNT(DISTINCT invoice_no),
        2
    ) AS average_order_value

FROM retailsalescleaned

GROUP BY country;