# Changelog

All notable changes to this project will be documented in this file.
Format based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [Unreleased]

### Added

- Project skeleton matching documented directory layout
- Tooling: ruff, mypy strict, pytest with coverage, pre-commit hooks
- pyproject.toml with hatchling backend and PEP 735 dependency groups
- YAML config templates for training, inference, and augmentation
- MIT LICENSE, README with quickstart and roadmap
- data/README.md template for dataset tracking
- Bootstrap import smoke test (tests/unit/test_imports.py): verifies all sub-packages are importable
