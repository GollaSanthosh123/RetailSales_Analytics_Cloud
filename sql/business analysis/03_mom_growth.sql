WITH monthly_sales AS
(
    SELECT
        invoice_year,
        invoice_month,
        SUM(revenue) AS monthly_revenue
    FROM retailsalescleaned
    GROUP BY
        invoice_year,
        invoice_month
),

growth_analysis AS
(
    SELECT
        invoice_year,
        invoice_month,
        monthly_revenue,

        LAG(monthly_revenue) OVER (
            ORDER BY invoice_year, invoice_month
        ) AS previous_month_revenue

    FROM monthly_sales
)

SELECT
    invoice_year,
    invoice_month,

    ROUND(monthly_revenue, 2)
        AS monthly_revenue,

    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,

    ROUND(
        (
            monthly_revenue
            - previous_month_revenue
        )
        * 100.0
        / previous_month_revenue,
        2
    ) AS mom_growth_percentage

FROM growth_analysis

ORDER BY
    invoice_year,
    invoice_month;