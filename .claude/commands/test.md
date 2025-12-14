---
allowed-tools: Bash
description: Run project tests with pytest
---

## Run Tests

Execute the test suite using pytest with appropriate options:

```bash
# Run all tests
python -m pytest tests/ -v

# Or with coverage
python -m pytest tests/ --cov=claude_agent_sdk --cov-report=term-missing

# Show output
python -m pytest tests/ -v -s
```

After tests complete, provide a summary:
- Total tests run
- Pass/fail count
- Any failures or errors
- Coverage percentage (if run with --cov)
- Recommendations for fixing failures
