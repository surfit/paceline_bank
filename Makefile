# Paceline Bank: one place for every project command.
# Used by you, the agents (see CLAUDE.md) and CI.
# Each target calls Python so it works on Windows and in CI (Linux).
# Indented lines MUST start with a Tab character.

.PHONY: dev test lint reset

dev:
	python scripts/dev.py

test:
	python -m pytest

lint:
	python scripts/lint.py

reset:
	python scripts/reset.py