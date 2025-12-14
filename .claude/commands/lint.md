---
allowed-tools: Bash
description: Run linting and formatting checks
---

## Lint and Format Code

Run the full linting and formatting pipeline:

```bash
# Run ruff linter with auto-fix
python -m ruff check src/ tests/ --fix

# Format code with ruff
python -m ruff format src/ tests/

# Type check with mypy
python -m mypy src/
```

After completion, report:
- Any unfixable linting errors
- Type checking results
- Files that were formatted
- Overall status (pass/fail)
