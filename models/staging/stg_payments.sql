SELECT
    payment_id,
    customer_id,
    amount,
    currency,
    status,
    payment_method,
    created_at::date AS payment_date
FROM {{ source('payments_app', 'payments') }};
