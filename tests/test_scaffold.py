import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]


class ScaffoldTests(unittest.TestCase):
    def test_readme_contains_required_sections(self) -> None:
        text = (ROOT / "README.md").read_text(encoding="utf-8")
        for section in (
            "## 1. Problem",
            "## 2. Architecture",
            "## 3. Stack",
            "## 4. Data flow",
            "## 5. How to run",
            "## 6. Results",
            "## 7. Operations",
        ):
            self.assertIn(section, text)

    def test_dbt_assets_exist(self) -> None:
        self.assertTrue((ROOT / "dbt_project.yml").exists())
        self.assertTrue((ROOT / "snapshots" / "customers_scd2.sql").exists())
        self.assertTrue((ROOT / "models" / "exposures.yml").exists())


if __name__ == "__main__":
    unittest.main()
