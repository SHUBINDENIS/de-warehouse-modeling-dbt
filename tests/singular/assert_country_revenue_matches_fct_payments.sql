WITH fact_totals AS (
    SELECT
        payment_date,
        country_code,
        currency,
        SUM(captured_amount) AS gross_revenue,
        SUM(captured_fee_amount) AS fee_revenue
    FROM {{ ref('fct_payments') }}
    GROUP BY 1, 2, 3
),
mart_totals AS (
    SELECT
        payment_date,
        country_code,
        currency,
        gross_revenue,
        fee_revenue
    FROM {{ ref('mart_revenue_by_country') }}
)
SELECT
    COALESCE(f.payment_date, m.payment_date) AS payment_date,
    COALESCE(f.country_code, m.country_code) AS country_code,
    COALESCE(f.currency, m.currency) AS currency
FROM fact_totals AS f
FULL OUTER JOIN mart_totals AS m
    ON f.payment_date = m.payment_date
   AND f.country_code = m.country_code
   AND f.currency = m.currency
WHERE COALESCE(f.gross_revenue, 0) <> COALESCE(m.gross_revenue, 0)
   OR COALESCE(f.fee_revenue, 0) <> COALESCE(m.fee_revenue, 0)
