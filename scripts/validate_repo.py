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
    ROOT / "docs" / "runbook.md",
    ROOT / "docs" / "dashboard_spec.md",
    ROOT / "models" / "staging" / "sources.yml",
    ROOT / "models" / "staging" / "stg_payments.sql",
    ROOT / "models" / "intermediate" / "int_payments_enriched.sql",
    ROOT / "models" / "marts" / "fct_revenue_daily.sql",
    ROOT / "models" / "marts" / "schema.yml",
    ROOT / "models" / "exposures.yml",
    ROOT / "snapshots" / "customers_scd2.sql",
    ROOT / "tests" / "test_scaffold.py",
]

README_SECTIONS = [
    "## 1. Problem",
    "## 2. Architecture",
    "## 3. Stack",
    "## 4. Data flow",
    "## 5. How to run",
    "## 6. Results",
    "## 7. Operations",
]


def main() -> None:
    missing = [str(path.relative_to(ROOT)) for path in REQUIRED_PATHS if not path.exists()]
    if missing:
        raise SystemExit(f"Missing required files: {missing}")

    text = README.read_text(encoding="utf-8")
    missing_sections = [section for section in README_SECTIONS if section not in text]
    if missing_sections:
        raise SystemExit(f"README missing sections: {missing_sections}")

    required_terms = ["Metric definitions", "Why this model exists", "SCD2 logic", "Freshness SLA", "Downstream usage"]
    missing_terms = [term for term in required_terms if term not in text]
    if missing_terms:
        raise SystemExit(f"README missing dbt terms: {missing_terms}")

    print("Repository scaffold is valid.")


if __name__ == "__main__":
    main()
