EXTRAS ?= --group dev

.PHONY: help install format lint typecheck test check train serve

help:
	@echo "Available targets:"
	@echo "  install   - sync dependencies (override: EXTRAS=...)"
	@echo "  format    - run ruff formatter"
	@echo "  lint      - run ruff linter"
	@echo "  typecheck - run mypy"
	@echo "  test      - run pytest"
	@echo "  check     - run lint + typecheck + test"
	@echo "  train     - [NOT YET IMPLEMENTED - requires ml extras]"
	@echo "  serve     - [NOT YET IMPLEMENTED - requires api extras]"
	@echo ""
	@echo "Override extras: make install EXTRAS='--group dev --extra ml'"

install:
	uv sync $(EXTRAS)

format:
	uv run ruff format src tests

lint:
	uv run ruff check src tests

typecheck:
	uv run mypy src

test:
	# PYTHONPATH unset: see CLAUDE.md Section 12 item 8 for rationale.
	PYTHONPATH="" uv run pytest

check: lint typecheck test

train:
	uv run python -m fire_smoke.training.train --config configs/train.yaml

serve:
	uv run uvicorn fire_smoke.api.main:app --reload --port 8000
