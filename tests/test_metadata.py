from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def test_exposures_define_downstream_usage() -> None:
    text = (ROOT / "models" / "exposures.yml").read_text(encoding="utf-8")
    assert "exposures:" in text
    assert text.count("- name:") >= 2


def test_sources_include_freshness() -> None:
    text = (ROOT / "models" / "staging" / "sources.yml").read_text(encoding="utf-8")
    assert "warn_after: {count: 6, period: hour}" in text
    assert "error_after: {count: 24, period: hour}" in text


def test_required_business_models_exist() -> None:
    for relative_path in (
        "models/marts/core/fct_payments.sql",
        "models/marts/core/dim_customers.sql",
        "models/marts/core/dim_merchants.sql",
        "models/marts/finance/mart_revenue_by_country.sql",
        "models/marts/customer/mart_customer_payments.sql",
        "models/marts/ops/mart_payment_success_metrics.sql",
    ):
        assert (ROOT / relative_path).exists()


def test_docs_index_highlights_key_workflows() -> None:
    text = (ROOT / "docs" / "README.md").read_text(encoding="utf-8")
    assert "make dbt-parse" in text
    assert "make dbt-build" in text
    assert "make dbt-freshness" in text
