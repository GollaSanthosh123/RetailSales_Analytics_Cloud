WITH order_summary AS
(
    SELECT
        invoice_no,
        customer_id,
        SUM(quantity) AS order_units,
        SUM(revenue) AS order_value
    FROM retailsalescleaned
    GROUP BY
        invoice_no,
        customer_id
)

SELECT
    ROUND(AVG(order_value), 2) AS average_order_value,
    ROUND(APPROX_PERCENTILE(order_value, 0.5), 2)
        AS median_order_value,
    ROUND(MIN(order_value), 2) AS minimum_order_value,
    ROUND(MAX(order_value), 2) AS maximum_order_value
FROM order_summary;