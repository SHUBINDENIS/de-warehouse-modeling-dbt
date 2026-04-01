# Sample Dashboard Specification

## Dashboard

Finance and merchant performance

## Questions answered

- How much captured revenue was processed by country yesterday?
- Which merchants are experiencing worsening payment success rates?
- Which customer segments have elevated failed payment counts?

## Required models

- `mart_revenue_by_country`
- `mart_payment_success_metrics`
- `mart_customer_payments`
- `dim_merchants`

## Expected refresh

Daily by `07:30 Europe/Amsterdam`
