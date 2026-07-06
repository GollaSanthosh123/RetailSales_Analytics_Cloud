WITH customer_frequency AS
(
    SELECT
        customer_id,
        COUNT(DISTINCT invoice_no) AS purchase_frequency
    FROM retailsalescleaned
    GROUP BY customer_id
)

SELECT
    CASE
        WHEN purchase_frequency = 1
            THEN '1 Order'

        WHEN purchase_frequency BETWEEN 2 AND 5
            THEN '2-5 Orders'

        WHEN purchase_frequency BETWEEN 6 AND 10
            THEN '6-10 Orders'

        ELSE '10+ Orders'
    END AS customer_group,

    COUNT(*) AS customer_count

FROM customer_frequency

GROUP BY 1

ORDER BY customer_count DESC;