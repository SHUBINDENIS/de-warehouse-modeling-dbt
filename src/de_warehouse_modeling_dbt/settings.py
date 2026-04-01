from dataclasses import dataclass


@dataclass(frozen=True)
class WarehouseSettings:
    profile_name: str = "de_warehouse_modeling_dbt"
    fact_model: str = "fct_payments"
    snapshot_name: str = "merchant_status_scd2"
    freshness_sla: str = "6 hours warning / 24 hours error"
