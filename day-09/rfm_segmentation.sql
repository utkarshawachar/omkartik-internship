WITH customer_rfm AS (
    SELECT
        customer_id,
        customer_name,
        DATEDIFF('day', MAX(order_date), DATE '2026-12-08') AS recency_days,
        COUNT(DISTINCT order_id) AS frequency,
        ROUND(SUM(amount), 2) AS monetary
    FROM orders
    GROUP BY customer_id, customer_name
),
rfm_scores AS (
    SELECT
        customer_id,
        customer_name,
        recency_days,
        frequency,
        monetary,
        (6 - NTILE(5) OVER (ORDER BY recency_days ASC)) AS r_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS m_score
    FROM customer_rfm
)
SELECT
    customer_id,
    customer_name,
    recency_days,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,
    ROUND((r_score + f_score + m_score) / 3.0, 2) AS avg_rfm_score,
    CAST(r_score AS VARCHAR) || CAST(f_score AS VARCHAR) || CAST(m_score AS VARCHAR) AS rfm_cell
FROM rfm_scores
ORDER BY avg_rfm_score DESC, monetary DESC;
