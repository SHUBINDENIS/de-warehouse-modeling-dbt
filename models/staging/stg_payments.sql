SELECT
    payment_id,
    customer_id,
    merchant_id,
    UPPER(country_code) AS country_code,
    amount,
    fee_amount,
    currency,
    LOWER(status) AS status,
    payment_method,
    processed_at::date AS payment_date,
    processed_at,
    is_refund,
    loaded_at
FROM {{ source('payments_app', 'payments') }}
