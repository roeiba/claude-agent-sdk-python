---
allowed-tools: Bash
description: Build the package wheel
---

## Build Package

Build the Python package wheel with bundled CLI:

```bash
# Install build dependencies if needed
pip install build twine

# Build wheel
python scripts/build_wheel.py

# Check the built package
python -m twine check dist/*
```

Report:
- Build success/failure
- Generated artifacts in dist/
- Any warnings or errors
- Package validation results
