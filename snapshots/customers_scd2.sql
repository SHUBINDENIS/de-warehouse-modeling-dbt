{% snapshot customers_scd2 %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_id',
        strategy='check',
        check_cols=['customer_tier', 'risk_segment']
    )
}}

SELECT
    customer_id,
    customer_tier,
    risk_segment,
    updated_at
FROM {{ source('payments_app', 'customers') }}

{% endsnapshot %}
