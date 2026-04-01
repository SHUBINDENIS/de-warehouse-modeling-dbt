SELECT
    payment_date,
    country_code,
    payment_method_group,
    COUNT(*) AS payments_total,
    SUM(is_captured) AS captured_payments,
    SUM(is_failed) AS failed_payments,
    SUM(is_refunded) AS refunded_payments,
    ROUND(AVG(CASE WHEN is_captured = 1 THEN 1.0 ELSE 0.0 END), 4) AS success_rate,
    SUM(captured_amount) AS captured_revenue
FROM {{ ref('fct_payments') }}
GROUP BY 1, 2, 3
