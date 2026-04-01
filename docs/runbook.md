# Runbook

## Standard start

```bash
make up
```

## Core dbt commands

```bash
dbt seed --profiles-dir .
dbt build --profiles-dir .
dbt docs generate --profiles-dir .
dbt docs serve --profiles-dir .
```

## Common incidents

### Freshness failure

- Confirm upstream load completion before rerunning dbt.
- Do not silently widen freshness thresholds just to turn alerts green.

### Snapshot growth surprise

- Check whether a noisy source column should be excluded from change tracking.
- Keep the SCD2 business intent clear: preserve meaningful dimension changes, not every raw mutation.

### Broken mart test

- Decide whether the source is wrong, the test is too strict, or the model logic regressed.

## Operational guidance

- Prefer incremental rebuilds for routine daily loads.
- Use `--full-refresh` only when the correction scope justifies the cost.
- Refresh docs and exposures after model interface changes.
