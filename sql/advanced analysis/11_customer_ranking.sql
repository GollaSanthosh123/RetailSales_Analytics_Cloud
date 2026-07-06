WITH customer_metrics AS
(
    SELECT
        customer_id,

        COUNT(DISTINCT invoice_no)
            AS total_orders,

        SUM(quantity)
            AS units_purchased,

        ROUND(SUM(revenue), 2)
            AS total_revenue

    FROM retailsalescleaned

    GROUP BY customer_id
)

SELECT
    customer_id,
    total_orders,
    units_purchased,
    total_revenue,

    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank

FROM customer_metrics

ORDER BY revenue_rank

LIMIT 20;