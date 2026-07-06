WITH reference_date AS
(
    SELECT
        MAX(invoice_timestamp) AS max_date
    FROM retailsalescleaned
),

customer_rfm AS
(
    SELECT
        customer_id,

        DATE_DIFF(
            'day',
            DATE(MAX(invoice_timestamp)),
            DATE((SELECT max_date FROM reference_date))
        ) AS recency,

        COUNT(DISTINCT invoice_no)
            AS frequency,

        ROUND(SUM(revenue), 2)
            AS monetary

    FROM retailsalescleaned

    GROUP BY customer_id
)

SELECT *
FROM customer_rfm
ORDER BY monetary DESC
LIMIT 20;

#SEGMENT

WITH reference_date AS
(
    SELECT
        MAX(invoice_timestamp) AS max_date
    FROM retailsalescleaned
),

customer_rfm AS
(
    SELECT
        customer_id,

        DATE_DIFF(
            'day',
            DATE(MAX(invoice_timestamp)),
            DATE((SELECT max_date FROM reference_date))
        ) AS recency,

        COUNT(DISTINCT invoice_no)
            AS frequency,

        SUM(revenue)
            AS monetary

    FROM retailsalescleaned

    GROUP BY customer_id
),

rfm_scores AS
(
    SELECT
        *,

        NTILE(4) OVER (
            ORDER BY recency DESC
        ) AS r_score,

        NTILE(4) OVER (
            ORDER BY frequency
        ) AS f_score,

        NTILE(4) OVER (
            ORDER BY monetary
        ) AS m_score

    FROM customer_rfm
)

SELECT
    customer_id,
    recency,
    frequency,
    ROUND(monetary, 2) AS monetary,
    r_score,
    f_score,
    m_score,

    CASE

        WHEN r_score >= 3
             AND f_score >= 3
             AND m_score >= 3
        THEN 'Champions'

        WHEN r_score >= 3
             AND f_score >= 2
        THEN 'Loyal Customers'

        WHEN r_score <= 2
             AND f_score >= 3
        THEN 'At Risk'

        WHEN r_score >= 3
             AND f_score <= 2
        THEN 'New or Promising'

        ELSE 'Needs Attention'

    END AS customer_segment

FROM rfm_scores

ORDER BY monetary DESC;