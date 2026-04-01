# de-warehouse-modeling-dbt

`de-warehouse-modeling-dbt` is an analytics engineering repository for warehouse modeling on top of fragmented payments data. It uses a layered dbt structure, tests, source freshness, exposures, SCD2 snapshots, and marts that answer finance and operations questions.

Key entrypoints:

- [docs/README.md](docs/README.md)
- [docs/architecture.md](docs/architecture.md)
- [docs/runbook.md](docs/runbook.md)
- [models/marts/](models/marts/)
- [snapshots/merchant_status_scd2.sql](snapshots/merchant_status_scd2.sql)

## 1. Problem

A payments company has several raw operational datasets:

- transactions from the payments platform
- customer attributes from CRM
- merchant metadata from onboarding and risk systems

Business teams need analytics they can trust for:

- revenue reporting
- payment success and failure trends
- customer payment behavior
- merchant performance
- country-level financial KPIs

Raw tables are not a stable analytics interface. Status logic is inconsistent, dimensions change over time, and every dashboard would otherwise rebuild the same joins and filters differently. This repository creates a documented warehouse layer where business logic is centralized and testable.

## 2. Architecture

```mermaid
flowchart LR
    A[raw.payments] --> B[staging]
    C[raw.customers] --> B
    D[raw.merchants] --> B
    E[reference.payment_methods] --> B
    B --> F[intermediate]
    B --> G[snapshots]
    F --> H[marts]
    G --> H
    H --> I[exposures]
    H --> J[Finance dashboards]
    H --> K[Merchant ops reporting]
```

The warehouse is organized around clear model responsibilities:

- `sources`: raw contracts and freshness expectations
- `staging`: one-source cleanup and normalization
- `intermediate`: reusable conformed logic and grain alignment
- `marts`: stakeholder-facing facts, dimensions, and KPI tables
- `snapshots`: historical tracking for merchant risk and lifecycle changes

## 3. Stack

- dbt Core: modeling, tests, docs generation, lineage, and snapshots
- Postgres: local warehouse target with simple reproducibility
- dbt seeds: deterministic raw and reference sample data for local runs
- GitHub Actions: parse/build validation and Python-side repository checks
- pytest: metadata-level regression checks around repo structure and modeling signals

The stack stays deliberately focused on warehouse modeling rather than adding unnecessary orchestration tooling.

## 4. Model Layers

### Staging

`models/staging/` keeps source cleanup close to the source:

- rename fields consistently
- normalize status/country/currency values
- cast types
- expose loaded timestamps for freshness

Key models:

- `stg_payments`
- `stg_customers`
- `stg_merchants`

### Intermediate

`models/intermediate/` holds reusable business logic that should not live directly in final marts:

- payment success flags
- revenue and fee components
- refund handling
- dimension joins and reusable customer / merchant attributes

Key model:

- `int_payments_enriched`

### Marts

`models/marts/` contains stakeholder-facing models at business grains:

- `fct_payments`
- `dim_customers`
- `dim_merchants`
- `mart_revenue_by_country`
- `mart_customer_payments`
- `mart_payment_success_metrics`

### Snapshots

`snapshots/merchant_status_scd2.sql` preserves historical merchant status, risk tier, and settlement plan changes using SCD2 semantics so analysts can understand how merchant state changed over time.

## 5. How to Run

### Start Postgres

```bash
make bootstrap
make up
```

### Install local dependencies

```bash
python -m pip install -e ".[dev]"
```

### Prepare dbt profile

```bash
cp profiles.yml.example profiles.yml
```

### Load sample raw data and build models

```bash
make dbt-parse
make dbt-seed
make dbt-build
```

### Generate and inspect docs

```bash
make dbt-docs
make dbt-docs-serve
```

### Run freshness and tests separately

```bash
make dbt-freshness
make dbt-test
```

## 6. Freshness / Quality

Freshness is defined at the source layer in `models/staging/sources.yml`. The expected SLA in this project is:

- warn after `6 hours`
- error after `24 hours`

Quality controls included in the repo:

- `not_null`
- `unique`
- `relationships`
- `accepted_values`
- custom business tests in `tests/singular/`

Testing strategy:

- schema tests protect keys, relationships, and accepted business enums close to the model contract
- singular tests protect downstream finance assumptions where a generic dbt test would be too weak
- `dbt build` runs models, tests, and snapshots together so local validation matches the warehouse dependency graph
- Python-side tests validate repository metadata, exposures, and documentation signals that support repeatable review

Examples:

- `payment_id` must be unique in `fct_payments`
- merchant and customer references must resolve
- payment status must be in the accepted business set
- country revenue mart must reconcile with the fact table

## 7. Snapshot Strategy

Merchant state is historically important in this scenario. Risk tier and settlement plan changes affect downstream reporting and operational interpretation, so the repository snapshots merchant history with SCD2 logic.

Why SCD2 here:

- finance and risk teams may need to know which merchant tier was active when a payment happened
- current-state dimensions alone cannot answer historical state questions
- snapshots make the historical contract explicit instead of leaving it implicit in overwritten raw tables

The current `dim_merchants` model is built from the latest active snapshot record, while the snapshot itself preserves the full change history.

## 8. Result Tables

### `fct_payments`

Atomic payment fact table used as the base analytics grain. Answers:

- What happened for each payment?
- Was it captured, failed, or refunded?
- What revenue and fee components should be counted?

### `dim_customers`

Customer dimension for segmentation and lifecycle analysis. Answers:

- Which segment and country does the customer belong to?
- When did the customer join?

### `dim_merchants`

Current merchant dimension enriched from the SCD2 snapshot. Answers:

- What is the merchant’s current risk tier, vertical, and settlement plan?

### `mart_revenue_by_country`

Country-level daily finance mart. Answers:

- Which countries generated the most captured revenue and fee revenue?

### `mart_customer_payments`

Customer-level aggregate mart. Answers:

- Which customers have the highest payment activity?
- Which segments have elevated failure rates?

### `mart_payment_success_metrics`

Daily success/failure KPI mart. Answers:

- What is the payment success rate by day, country, and payment method?
- Are failure rates moving unfavorably in a way that requires investigation?
