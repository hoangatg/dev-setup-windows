# 🐍 Python Setup

## Install Python 3.13

```powershell
winget install Python.Python.3.13
```

## uv — Ultra-Fast Package Manager

```powershell
winget install astral-sh.uv
```

`uv` is 10-100x faster than `pip` for installing packages. Use it everywhere:

```powershell
# Create virtual environment
uv venv

# Install packages
uv pip install django flask fastapi

# Install from requirements
uv pip install -r requirements.txt

# Sync from pyproject.toml
uv sync
```

## Ruff — Lightning Linter

```powershell
winget install charliermarsh.Ruff
```

Ruff replaces Black, isort, flake8, and pyflakes — written in Rust, 100x faster.

```powershell
ruff check .         # Lint
ruff check --fix .   # Auto-fix
ruff format .        # Format (like Black)
```
