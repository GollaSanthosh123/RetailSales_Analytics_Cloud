WITH customer_sales AS
(
    SELECT
        customer_id,
        SUM(revenue) AS customer_revenue
    FROM retailsalescleaned
    GROUP BY customer_id
),

ranked_customers AS
(
    SELECT
        customer_id,
        customer_revenue,

        ROW_NUMBER() OVER (
            ORDER BY customer_revenue DESC
        ) AS customer_rank,

        COUNT(*) OVER ()
            AS total_customer_count

    FROM customer_sales
)

SELECT
    ROUND(
        100.0
        * SUM(
            CASE
                WHEN customer_rank
                     <= total_customer_count * 0.20
                THEN customer_revenue
                ELSE 0
            END
        )
        / SUM(customer_revenue),
        2
    ) AS top_20_percent_customer_revenue_share

FROM ranked_customers;