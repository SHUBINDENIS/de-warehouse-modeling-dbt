# Documentation Index

Use this directory as the operator and reviewer entrypoint for the warehouse.

## Start here

- [architecture.md](architecture.md): model graph, layer boundaries, and design decisions
- [runbook.md](runbook.md): local run, snapshots, freshness checks, and incident handling
- [dashboard_spec.md](dashboard_spec.md): example downstream dashboard contract and refresh expectations

## Core warehouse assets

- [`models/staging/`](../models/staging): source contracts, freshness, and source-aligned cleanup
- [`models/intermediate/`](../models/intermediate): reusable conformed payment logic
- [`models/marts/`](../models/marts): stakeholder-facing facts, dimensions, and KPI marts
- [`snapshots/`](../snapshots): SCD2 history for merchant status and settlement plan changes
- [`tests/singular/`](../tests/singular): business validation queries that protect downstream reporting assumptions

## Common workflows

- Validate project graph: `make dbt-parse`
- Load seeds and build models: `make dbt-seed && make dbt-build`
- Re-run freshness only: `make dbt-freshness`
- Re-run snapshot only: `make dbt-snapshot`
- Generate docs artifacts: `make dbt-docs`
