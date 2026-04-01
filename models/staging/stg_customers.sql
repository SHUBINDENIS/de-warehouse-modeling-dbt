SELECT
    customer_id,
    UPPER(customer_country) AS customer_country,
    customer_segment,
    customer_status,
    acquisition_channel,
    signup_date,
    loaded_at
FROM {{ source('payments_app', 'customers') }}
