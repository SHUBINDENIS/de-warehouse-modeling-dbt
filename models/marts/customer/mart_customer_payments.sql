SELECT
    payment_date,
    customer_id,
    customer_country,
    customer_segment,
    acquisition_channel,
    COUNT(*) AS payments_total,
    SUM(is_captured) AS captured_payments,
    SUM(is_failed) AS failed_payments,
    SUM(captured_amount) AS captured_revenue,
    SUM(captured_fee_amount) AS fee_revenue,
    AVG(CASE WHEN is_captured = 1 THEN amount END) AS avg_captured_ticket
FROM {{ ref('int_payments_enriched') }}
GROUP BY 1, 2, 3, 4, 5
