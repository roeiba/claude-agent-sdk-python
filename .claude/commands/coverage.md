---
allowed-tools: Bash
description: Generate test coverage report
---

## Generate Coverage Report

Run tests with coverage reporting:

```bash
# Generate coverage report
python -m pytest tests/ --cov=claude_agent_sdk --cov-report=html --cov-report=term-missing

# Show coverage summary
python -m coverage report
```

Report:
- Overall coverage percentage
- Files with low coverage (< 90%)
- Uncovered lines
- Path to HTML report (htmlcov/index.html)
- Recommendations for improving coverage
