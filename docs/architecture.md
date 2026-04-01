# Architecture

## Overview

The repository is organized as a standard dbt project:

- sources and freshness live with staging declarations
- business logic is layered through intermediate and mart models
- history-preserving changes are modeled through snapshots
- downstream dependencies are documented through exposures

## Components

- `models/staging/`: source cleanup and renaming
- `models/intermediate/`: reusable model logic
- `models/marts/`: stakeholder-facing metrics and tables
- `snapshots/`: SCD2 state tracking
- `docs/dashboard_spec.md`: example downstream contract

## Design decisions

- marts should answer business questions directly
- snapshots are included early because historical correctness is a strong portfolio signal
- exposures document who depends on which models and why
