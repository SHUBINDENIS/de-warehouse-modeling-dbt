SELECT
    customer_id,
    customer_country,
    customer_segment,
    customer_status,
    acquisition_channel,
    signup_date
FROM {{ ref('stg_customers') }}
