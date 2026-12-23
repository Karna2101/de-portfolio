.RECIPEPREFIX = >
.PHONY: help setup lint fmt test

help:            ## list commands
> @grep -E '^[a-z]+:.*##' Makefile | awk -F':.*## ' '{printf "  %-10s %s\n", $$1, $$2}'

setup:           ## install pinned dependencies
> uv sync

lint:            ## check style and types
> uv run ruff check .
> uv run ruff format --check .
> uv run mypy projects tests

fmt:             ## auto-format code
> uv run ruff format .
> uv run ruff check --fix .

test:            ## run tests
> uv run pytest -q
