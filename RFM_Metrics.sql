WITH rfm AS
(
    SELECT
        customer_id,
        DATEDIFF(
            (SELECT MAX(order_date) FROM sales),
            MAX(order_date)
        ) AS recency,
        COUNT(DISTINCT order_id) AS frequency,
        SUM(amount) AS monetary
    FROM sales
    GROUP BY customer_id
),

rfm_scores AS
(
    SELECT
        customer_id,
        recency,
        frequency,
        monetary,

        NTILE(5) OVER (
            ORDER BY recency DESC
        ) AS R_Score,

        NTILE(5) OVER (
            ORDER BY frequency ASC
        ) AS F_Score,

        NTILE(5) OVER (
            ORDER BY monetary ASC
        ) AS M_Score

    FROM rfm
)

SELECT *,
       CONCAT(R_Score, F_Score, M_Score) AS RFM_Score
FROM rfm_scores;
