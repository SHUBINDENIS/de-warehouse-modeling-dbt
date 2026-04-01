WITH current_snapshot AS (
    SELECT *
    FROM {{ ref('merchant_status_scd2') }}
    WHERE dbt_valid_to IS NULL
)
SELECT
    merchant_id,
    merchant_name,
    merchant_country,
    vertical,
    merchant_status,
    risk_tier,
    settlement_plan,
    onboarded_at,
    dbt_valid_from AS current_record_valid_from
FROM current_snapshot
