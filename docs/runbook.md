# Runbook

## Start the local environment

```bash
make bootstrap
make up
python -m pip install -e ".[dev]"
```

## Run dbt end to end

```bash
make dbt-seed
make dbt-build
```

## Generate and inspect docs

```bash
make dbt-docs
make dbt-docs-serve
```

## Re-run snapshots

```bash
make dbt-snapshot
```

Use this when merchant source attributes changed and you need to refresh the SCD2 history before rebuilding marts.

## Validate freshness issues

```bash
make dbt-freshness
```

If freshness fails:

1. confirm that raw seed or upstream source data was updated as expected
2. inspect the `loaded_at` column in the relevant source
3. do not weaken thresholds without explaining the SLA trade-off

To inspect the source timestamps directly:

```bash
docker compose exec postgres psql -U analytics -d warehouse -c \
  "select max(loaded_at) as latest_loaded_at from raw.payments;"
```

## Troubleshoot failing tests

### Relationship failure

- check whether the dimension source is stale or incomplete
- inspect `stg_*` models before changing marts

### Accepted values failure

- verify whether the source introduced a new business status
- update the model contract and docs deliberately if the new value is real

### Singular business test failure

- compare `mart_revenue_by_country` back to `fct_payments`
- fix the transformation logic before overriding the test

## Inspect marts

```bash
docker compose exec postgres psql -U analytics -d warehouse -c \
  "select * from analytics.mart_revenue_by_country order by payment_date, country_code;"
```

```bash
docker compose exec postgres psql -U analytics -d warehouse -c \
  "select * from analytics.mart_payment_success_metrics order by payment_date;"
```

## Inspect snapshot history

```bash
docker compose exec postgres psql -U analytics -d warehouse -c \
  "select merchant_id, status, risk_tier, dbt_valid_from, dbt_valid_to from analytics.merchant_status_scd2 order by merchant_id, dbt_valid_from;"
```
