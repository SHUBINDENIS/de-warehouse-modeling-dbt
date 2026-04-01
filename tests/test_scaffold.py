from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


def test_readme_contains_required_sections() -> None:
    text = (ROOT / "README.md").read_text(encoding="utf-8")
    for section in (
        "## 1. Problem",
        "## 2. Architecture",
        "## 3. Stack",
        "## 4. Model Layers",
        "## 5. How to Run",
        "## 6. Freshness / Quality",
        "## 7. Snapshot Strategy",
        "## 8. Result Tables",
    ):
        assert section in text


def test_dbt_assets_exist() -> None:
    assert (ROOT / "dbt_project.yml").exists()
    assert (ROOT / "snapshots" / "merchant_status_scd2.sql").exists()
    assert (ROOT / "models" / "exposures.yml").exists()
