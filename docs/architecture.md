# Architecture

## Overview

This repository models a payments analytics warehouse with dbt. The design goal is a clean semantic layer for finance, merchant operations, and self-serve analysis.

```mermaid
flowchart TD
    A[raw.payments] --> B[stg_payments]
    C[raw.customers] --> D[stg_customers]
    E[raw.merchants] --> F[stg_merchants]
    G[reference.payment_methods] --> B
    B --> H[int_payments_enriched]
    D --> I[dim_customers]
    E --> J[merchant_status_scd2 snapshot]
    J --> K[dim_merchants]
    H --> L[fct_payments]
    L --> M[mart_revenue_by_country]
    L --> N[mart_customer_payments]
    L --> O[mart_payment_success_metrics]
    M --> P[finance exposure]
    O --> Q[merchant ops exposure]
```

## Core design decisions

- staging models stay source-aligned and do not carry business KPIs
- intermediate models centralize reusable business logic such as captured revenue and refund handling
- marts are modeled at stakeholder-facing grains
- merchant history is preserved with snapshots because current-state dimensions are not enough for historical reporting
- source freshness lives with source definitions so stale upstream data is visible before dashboards drift

## Layers

- `models/staging/`
  Normalization, standard naming, type cleanup, and raw source contracts
- `models/intermediate/`
  Conformed payment logic and reusable joins
- `models/marts/core/`
  Canonical fact and dimension models
- `models/marts/finance/`
  Finance-facing country revenue marts
- `models/marts/customer/`
  Customer payment behavior aggregates
- `models/marts/ops/`
  Success/failure KPI marts for merchant and payment operations
- `snapshots/`
  Merchant SCD2 history

## Why this shape works

The structure keeps business logic reviewable and reusable. Stakeholder-facing marts depend on a stable fact model rather than directly querying staging, and snapshots preserve historical meaning when merchant attributes change.
