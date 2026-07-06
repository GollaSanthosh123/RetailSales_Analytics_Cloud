WITH product_sales AS
(
    SELECT
        stock_code,
        description,

        SUM(quantity)
            AS units_sold,

        SUM(revenue)
            AS product_revenue

    FROM retailsalescleaned

    GROUP BY
        stock_code,
        description
),

total_sales AS
(
    SELECT
        SUM(product_revenue)
            AS total_revenue
    FROM product_sales
)

SELECT
    stock_code,
    description,
    units_sold,

    ROUND(product_revenue, 2)
        AS product_revenue,

    ROUND(
        product_revenue * 100.0
        / total_revenue,
        2
    ) AS revenue_contribution_percentage

FROM product_sales

CROSS JOIN total_sales

ORDER BY product_revenue DESC

LIMIT 20;