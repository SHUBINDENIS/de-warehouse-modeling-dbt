{{ config(
    materialized='incremental',
    unique_key='payment_date'
) }}

SELECT
    payment_date,
    currency,
    SUM(approved_amount) AS gross_revenue,
    COUNT(*) AS payments_total
FROM {{ ref('int_payments_enriched') }}
GROUP BY 1, 2

{% if is_incremental() %}
  HAVING payment_date >= (
      SELECT COALESCE(MAX(payment_date), '1900-01-01'::date)
      FROM {{ this }}
  )
{% endif %}
