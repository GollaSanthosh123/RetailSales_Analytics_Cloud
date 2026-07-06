CREATE OR REPLACE VIEW vw_product_performance AS

SELECT
    stock_code,
    description,

    SUM(quantity)
        AS units_sold,

    ROUND(
        SUM(revenue),
        2
    ) AS total_revenue,

    COUNT(
        DISTINCT invoice_no
    ) AS order_frequency,

    COUNT(
        DISTINCT customer_id
    ) AS unique_customers

FROM retailsalescleaned

GROUP BY
    stock_code,
    description;