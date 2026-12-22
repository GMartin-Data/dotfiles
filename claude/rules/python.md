---
paths:
  - "**/*.py"
---
# Python Conventions

- Docstrings: Google style
- Logging: structlog in application code, never print() for logging or debugging; print() is fine for the output of a script or command-line tool
- Type hints on all public function signatures
- Let ruff handle formatting — don't restate rules discoverable in pyproject.toml or pre-commit config
- Prefer pathlib over os.path
- Use `from __future__ import annotations` for modern type syntax in all modules
