SELECT
    payment_date,
    country_code,
    currency,
    SUM(captured_amount) AS gross_revenue,
    SUM(captured_fee_amount) AS fee_revenue,
    SUM(refunded_amount) AS refunded_amount,
    COUNT(*) AS payments_total,
    SUM(is_captured) AS captured_payments,
    SUM(is_failed) AS failed_payments
FROM {{ ref('fct_payments') }}
GROUP BY 1, 2, 3
