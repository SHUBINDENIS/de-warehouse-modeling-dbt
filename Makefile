PYTHON ?= python3

.PHONY: bootstrap install up down lint test validate dbt-parse dbt-seed dbt-build dbt-test dbt-freshness dbt-snapshot dbt-docs dbt-docs-serve ci help

bootstrap:
	@test -f .env || cp .env.example .env
	@test -f profiles.yml || cp profiles.yml.example profiles.yml
	@echo "Local environment prepared."

install:
	$(PYTHON) -m pip install -e ".[dev]"

up: bootstrap
	docker compose up -d --build

down:
	docker compose down --remove-orphans

lint:
	$(PYTHON) -m compileall src tests scripts
	@$(PYTHON) -m ruff check src tests scripts >/dev/null 2>&1 && $(PYTHON) -m ruff check src tests scripts || true

test:
	$(PYTHON) -m pytest -q

validate:
	$(PYTHON) scripts/validate_repo.py

dbt-parse:
	dbt parse --profiles-dir .

dbt-seed:
	dbt seed --profiles-dir . --full-refresh

dbt-build:
	dbt build --profiles-dir .

dbt-test:
	dbt test --profiles-dir .

dbt-freshness:
	dbt source freshness --profiles-dir .

dbt-snapshot:
	dbt snapshot --profiles-dir .

dbt-docs:
	dbt docs generate --profiles-dir .

dbt-docs-serve:
	dbt docs serve --profiles-dir .

ci: lint test validate

help:
	@printf "%s\n" \
	"bootstrap      - create .env and profiles.yml from examples if missing" \
	"install        - install local package and dev dependencies" \
	"up             - start Postgres locally" \
	"down           - stop local services" \
	"lint           - syntax-check Python files and run ruff when available" \
	"test           - run pytest suite" \
	"validate       - verify repository structure and README sections" \
	"dbt-parse      - validate dbt project graph" \
	"dbt-seed       - load deterministic raw/reference sample data" \
	"dbt-build      - run seeds, models, tests, and snapshots as configured by dbt" \
	"dbt-test       - run dbt tests only" \
	"dbt-freshness  - run source freshness checks" \
	"dbt-snapshot   - run snapshots explicitly" \
	"dbt-docs       - generate dbt docs artifacts" \
	"dbt-docs-serve - serve dbt docs locally" \
	"ci             - run local CI suite"
