SELECT
    p.payment_id,
    p.customer_id,
    p.merchant_id,
    p.country_code,
    p.currency,
    p.payment_method,
    pm.payment_method_group,
    p.payment_date,
    p.processed_at,
    p.status,
    p.is_refund,
    p.amount,
    p.fee_amount,
    c.customer_country,
    c.customer_segment,
    c.customer_status,
    c.acquisition_channel,
    m.merchant_country,
    m.vertical,
    CASE WHEN p.status = 'captured' THEN 1 ELSE 0 END AS is_captured,
    CASE WHEN p.status = 'failed' THEN 1 ELSE 0 END AS is_failed,
    CASE WHEN p.status = 'refunded' THEN 1 ELSE 0 END AS is_refunded,
    CASE WHEN p.status = 'captured' THEN p.amount ELSE 0 END AS captured_amount,
    CASE WHEN p.status = 'captured' THEN p.fee_amount ELSE 0 END AS captured_fee_amount,
    CASE WHEN p.status = 'refunded' THEN p.amount ELSE 0 END AS refunded_amount,
    CASE WHEN p.status = 'failed' THEN p.amount ELSE 0 END AS failed_amount
FROM {{ ref('stg_payments') }} AS p
LEFT JOIN {{ ref('stg_customers') }} AS c
    ON p.customer_id = c.customer_id
LEFT JOIN {{ ref('stg_merchants') }} AS m
    ON p.merchant_id = m.merchant_id
LEFT JOIN {{ ref('payment_methods') }} AS pm
    ON p.payment_method = pm.payment_method
