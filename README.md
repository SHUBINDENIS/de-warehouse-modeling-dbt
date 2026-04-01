# de-warehouse-modeling-dbt

Production-style dbt warehouse scaffold for analytics engineering and data modeling. The repository is designed to demonstrate staging, marts, SCD2 snapshots, dbt tests, freshness rules, exposures, and a docs-first modeling workflow.

## 1. Problem

Analytics teams need trustworthy finance and customer metrics, but raw source tables are too unstable for direct dashboard use. This repository defines a warehouse model that separates operational noise from business-ready entities and metrics.

## 2. Architecture

```mermaid
flowchart LR
    A[Raw source tables] --> B[staging models]
    B --> C[intermediate models]
    C --> D[marts]
    B --> E[snapshots]
    D --> F[exposures]
    D --> G[BI dashboard]
```

The repository follows a layered dbt structure so source cleanup, business logic, and reporting outputs remain clearly separated.

## 3. Stack

- dbt: data modeling, tests, documentation, and lineage graph
- Postgres: local development warehouse target
- Snapshots: SCD2 history for customer attribute changes
- Exposures: documented downstream dependencies
- GitHub Actions: lint, tests, and scaffold validation

## 4. Data flow

1. Source tables are declared with freshness expectations.
2. Staging models normalize field names and types.
3. Intermediate models encode reusable business logic.
4. Mart models expose metrics ready for dashboards and stakeholder consumption.
5. Snapshots preserve historical customer state changes for longitudinal analysis.

## 5. How to run

```bash
make up
```

This starts the local Postgres target. Then configure `.env` and use dbt commands such as `dbt seed`, `dbt run`, and `dbt test` when the implementation is added.

## 6. Results

The scaffold is prepared for these outputs:

- `stg_payments`: clean source-aligned payment records
- `int_payments_enriched`: reusable business logic layer
- `fct_revenue_daily`: daily revenue mart
- `customer_snapshot`: SCD2 customer history
- `finance_dashboard`: documented exposure for downstream analytics

## 7. Operations

- Backfill: use incremental model filters or full-refresh depending on model cost and correction scope
- Retries: rerun `dbt build` after source fixes; snapshots remain history-preserving
- Common failures: source freshness breach, failing tests, broken contracts, late source reload
- Monitoring: source freshness, test failures, run duration, model lineage impact
- SLA: finance marts refreshed by `07:30 Europe/Amsterdam`

### Metric definitions

`gross_revenue` is the sum of approved payment amounts before refunds. `net_revenue` should subtract refunded volume once refund logic is added. Metrics belong in marts because stakeholders consume them there, not in staging.

### Why this model exists

The model exists to provide one stable semantic layer for finance and growth teams. Without it, each dashboard re-implements payment status rules and time windows differently.

### SCD2 logic

Customer tier and risk segment changes are tracked with dbt snapshots so analysts can ask what the customer attributes were at the time a payment happened.

### Freshness SLA

Source freshness checks should fail fast when upstream tables are older than the daily SLA, preventing silent dashboard staleness.

### Downstream usage

The intended downstream consumers are finance dashboards, monthly close reporting, and self-serve analysis notebooks.
