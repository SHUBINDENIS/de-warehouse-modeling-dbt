SELECT
    merchant_id,
    merchant_name,
    UPPER(merchant_country) AS merchant_country,
    vertical,
    merchant_status,
    risk_tier,
    settlement_plan,
    onboarded_at,
    updated_at,
    loaded_at
FROM {{ source('payments_app', 'merchants') }}
