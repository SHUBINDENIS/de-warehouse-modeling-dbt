from dataclasses import dataclass


@dataclass(frozen=True)
class WarehouseSettings:
    profile_name: str = "de_warehouse_modeling_dbt"
    mart_name: str = "fct_revenue_daily"
    snapshot_name: str = "customer_snapshot"
    freshness_sla: str = "24 hours"
