PYTHON ?= python3

.PHONY: bootstrap up down lint test validate dbt-smoke ci help

bootstrap:
	@test -f .env || cp .env.example .env
	@echo "Local environment prepared."

up: bootstrap
	docker compose up -d --build

down:
	docker compose down --remove-orphans

lint:
	$(PYTHON) -m compileall src tests scripts

test:
	$(PYTHON) -m unittest discover -s tests -p 'test_*.py'

validate:
	$(PYTHON) scripts/validate_repo.py

dbt-smoke:
	@sh -c 'command -v dbt >/dev/null 2>&1 && dbt parse --profiles-dir . || echo "dbt is not installed locally; skipping parse"' 

ci: lint test validate

help:
	@printf "%s\n" \
	"bootstrap  - create .env from .env.example if missing" \
	"up         - start local services with docker compose" \
	"down       - stop local services" \
	"lint       - syntax-check Python sources" \
	"test       - run repository tests" \
	"validate   - verify scaffold completeness" \
	"dbt-smoke  - run dbt parse if dbt is installed" \
	"ci         - run local CI suite"
