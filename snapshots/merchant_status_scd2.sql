{% snapshot merchant_status_scd2 %}

{{
    config(
        unique_key='merchant_id',
        strategy='check',
        check_cols=['merchant_status', 'risk_tier', 'settlement_plan']
    )
}}

SELECT
    merchant_id,
    merchant_name,
    merchant_country,
    vertical,
    merchant_status,
    risk_tier,
    settlement_plan,
    onboarded_at,
    updated_at,
    loaded_at
FROM {{ source('payments_app', 'merchants') }}

{% endsnapshot %}
