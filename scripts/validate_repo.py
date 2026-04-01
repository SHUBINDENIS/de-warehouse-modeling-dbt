from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
README = ROOT / "README.md"

REQUIRED_PATHS = [
    ROOT / "Makefile",
    ROOT / "compose.yml",
    ROOT / ".env.example",
    ROOT / ".gitignore",
    ROOT / ".github" / "workflows" / "ci.yml",
    ROOT / "dbt_project.yml",
    ROOT / "profiles.yml.example",
    ROOT / "docs" / "architecture.md",
    ROOT / "docs" / "README.md",
    ROOT / "docs" / "runbook.md",
    ROOT / "docs" / "dashboard_spec.md",
    ROOT / "models" / "staging" / "sources.yml",
    ROOT / "models" / "staging" / "stg_payments.sql",
    ROOT / "models" / "staging" / "stg_customers.sql",
    ROOT / "models" / "staging" / "stg_merchants.sql",
    ROOT / "models" / "staging" / "schema.yml",
    ROOT / "models" / "intermediate" / "int_payments_enriched.sql",
    ROOT / "models" / "intermediate" / "schema.yml",
    ROOT / "models" / "marts" / "core" / "fct_payments.sql",
    ROOT / "models" / "marts" / "core" / "dim_customers.sql",
    ROOT / "models" / "marts" / "core" / "dim_merchants.sql",
    ROOT / "models" / "marts" / "finance" / "mart_revenue_by_country.sql",
    ROOT / "models" / "marts" / "customer" / "mart_customer_payments.sql",
    ROOT / "models" / "marts" / "ops" / "mart_payment_success_metrics.sql",
    ROOT / "models" / "marts" / "core" / "schema.yml",
    ROOT / "models" / "marts" / "finance" / "schema.yml",
    ROOT / "models" / "marts" / "customer" / "schema.yml",
    ROOT / "models" / "marts" / "ops" / "schema.yml",
    ROOT / "models" / "exposures.yml",
    ROOT / "snapshots" / "merchant_status_scd2.sql",
    ROOT / "seeds" / "raw" / "payments.csv",
    ROOT / "seeds" / "raw" / "customers.csv",
    ROOT / "seeds" / "raw" / "merchants.csv",
    ROOT / "seeds" / "reference" / "payment_methods.csv",
    ROOT / "tests" / "singular" / "assert_country_revenue_matches_fct_payments.sql",
    ROOT / "tests" / "test_scaffold.py",
    ROOT / "tests" / "test_metadata.py",
]

README_SECTIONS = [
    "## 1. Problem",
    "## 2. Architecture",
    "## 3. Stack",
    "## 4. Model Layers",
    "## 5. How to Run",
    "## 6. Freshness / Quality",
    "## 7. Snapshot Strategy",
    "## 8. Result Tables",
]


def main() -> None:
    missing = [str(path.relative_to(ROOT)) for path in REQUIRED_PATHS if not path.exists()]
    if missing:
        raise SystemExit(f"Missing required files: {missing}")

    text = README.read_text(encoding="utf-8")
    missing_sections = [section for section in README_SECTIONS if section not in text]
    if missing_sections:
        raise SystemExit(f"README missing sections: {missing_sections}")

    required_terms = [
        "fct_payments",
        "dim_customers",
        "dim_merchants",
        "mart_revenue_by_country",
        "mart_customer_payments",
        "mart_payment_success_metrics",
        "freshness",
        "SCD2",
        "exposures",
    ]
    missing_terms = [term for term in required_terms if term not in text]
    if missing_terms:
        raise SystemExit(f"README missing dbt terms: {missing_terms}")

    print("Repository scaffold is valid.")


if __name__ == "__main__":
    main()
