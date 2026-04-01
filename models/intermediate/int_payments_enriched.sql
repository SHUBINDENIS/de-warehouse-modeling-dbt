SELECT
    payment_id,
    customer_id,
    amount,
    currency,
    status,
    payment_method,
    payment_date,
    CASE
        WHEN status = 'approved' THEN amount
        ELSE 0
    END AS approved_amount
FROM {{ ref('stg_payments') }};
