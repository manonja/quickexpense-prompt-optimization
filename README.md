# QE Prompt Optimization

DSPy experimentation for QuickExpense prompt optimization.

## Overview

This project uses [DSPy](https://github.com/stanfordnlp/dspy) to experiment with and optimize prompts for the QuickExpense application. It includes a full development environment with strict type checking, linting, and automated testing.

## Prerequisites

- **uv** - Fast Python package installer ([install guide](https://docs.astral.sh/uv/getting-started/installation/))
- **Docker & Docker Compose** - For containerized development (required for Mac AMD64 with PyTorch)
- **Python 3.12+** - If running locally without Docker

## Quick Start

### Option 1: Docker (Recommended for Mac AMD64)

Since PyTorch doesn't support AMD64 on Mac, we use Docker with linux/amd64 platform:

```bash
# Build and run the development environment
docker-compose up -d

# Access the marimo notebook server at http://localhost:8080
```

The development container includes:
- PyTorch 2.5.1 with CUDA 12.4 support
- All project dependencies via uv
- Marimo notebook server for interactive experimentation
- Live code reloading (src/, tests/, notebooks/ are mounted)

### Option 2: Local Development (Linux/WSL)

```bash
# Sync dependencies
uv sync

# Activate virtual environment
source .venv/bin/activate  # or `uv run` prefix commands

# Run marimo notebooks
uv run marimo edit notebooks/
```

## Project Structure

```
.
├── src/qe_po/          # Main package code
├── tests/              # Pytest test suite
├── notebooks/          # Marimo experiment notebooks
├── docs/notebooks/     # Auto-exported markdown (from pre-commit)
├── pyproject.toml      # Project config, dependencies, tool settings
├── Dockerfile          # Multi-stage build with PyTorch + uv
└── docker-compose.yml  # Development environment orchestration
```

## Development Workflow

### Working with Marimo Notebooks

Create new experiments in the `notebooks/` directory:

```bash
# Create a new marimo notebook
uv run marimo new notebooks/experiment_name.py

# Edit existing notebooks
uv run marimo edit notebooks/experiment_name.py
```

Marimo notebooks are Python files, not JSON. They're:
- Version control friendly
- Executable as regular Python scripts
- Automatically exported to markdown via pre-commit hooks

### Pre-commit Hooks

Install pre-commit hooks for automated quality checks:

```bash
uv run pre-commit install
```

Hooks run on every commit:
- **ruff** - Linting and formatting (strict mode)
- **mypy** - Static type checking (strict mode)
- **pyright** - Additional type checking
- **marimo-export-md** - Auto-export notebooks to docs/notebooks/*.md

Run manually:
```bash
uv run pre-commit run --all-files
```

### Running Tests

```bash
# Run all tests
uv run pytest

# Run with coverage
uv run pytest --cov=src/qe_po --cov-report=html

# Run specific test markers
uv run pytest -m unit      # Fast unit tests
uv run pytest -m integration
uv run pytest -m slow
```

### Code Quality

The project uses strict linting and type checking:

```bash
# Format and lint
uv run ruff format .
uv run ruff check . --fix

# Type checking
uv run mypy src/
uv run pyright src/
```

**Ruff configuration** (from pyproject.toml):
- Line length: 88
- Target: Python 3.12
- Enabled rules: D, S, B, ANN, G, T20, PT, SIM, ARG, I, C90, PD, N, E, W, PLE, PLR, RUF
- Strict docstring, annotation, and security checks

## Docker Development

### Building

```bash
# Build with buildx for linux/amd64
docker-compose build

# Force rebuild without cache
docker-compose build --no-cache
```

### Running

```bash
# Start development environment (detached)
docker-compose up -d

# View logs
docker-compose logs -f

# Stop environment
docker-compose down
```

### Accessing the Container

```bash
# Open bash shell in running container
docker-compose exec dev /bin/bash

# Run one-off commands
docker-compose run --rm dev uv run pytest
```

### Volume Mounts

Changes to these directories are immediately reflected in the container:
- `./src` → `/app/src`
- `./tests` → `/app/tests`
- `./notebooks` → `/app/notebooks`
- `./docs` → `/app/docs`

The `uv-cache` volume persists package downloads across rebuilds.

## Dependencies

### Core
- **dspy-ai** - Prompt optimization framework
- **sentence-transformers** - Embeddings for semantic search
- **torch** - PyTorch (2.1-2.3)
- **pydantic** - Data validation and settings

### Development
- **pytest** - Testing framework with async and coverage support
- **ruff** - Linting and formatting
- **mypy** + **pyright** - Static type checking
- **pre-commit** - Git hooks automation
- **marimo** - Reactive notebook environment

## Configuration

All project settings are in `pyproject.toml`:
- Build system (hatchling)
- Dependencies and optional groups
- Tool configurations (ruff, mypy, pyright, pytest, coverage)

## Contributing

1. Create a new branch for your work
2. Make changes with tests
3. Ensure pre-commit hooks pass
4. Run full test suite: `uv run pytest`
5. Submit PR with clear description

## License

MIT
