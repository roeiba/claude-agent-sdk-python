# Type Safety Rules

## Overview
This project uses strict mypy type checking. All code must have complete type hints and pass mypy without errors.

## Rules

### 1. All Functions Must Have Type Hints
Every function must have type hints for all parameters and return values.

```python
# ✅ CORRECT
async def query(prompt: str, options: Optional[ClaudeAgentOptions] = None) -> AsyncIterator[Message]:
    ...

# ❌ WRONG
async def query(prompt, options=None):
    ...
```

### 2. Parameterize Generic Types
Never use bare List, Dict, etc. Always specify element types.

```python
# ✅ CORRECT
def get_items() -> List[str]:
    ...

# ❌ WRONG
def get_items() -> list:
    ...
```

### 3. Explicit Optional Types
Never use implicit Optional with None default.

```python
# ✅ CORRECT
def process(value: Optional[str] = None) -> Optional[str]:
    ...

# ❌ WRONG
def process(value: str = None) -> str:
    ...
```

### 4. Avoid Any Type
Use Any only when absolutely necessary and document why.

```python
# ❌ AVOID
def process(data: Any) -> Any:
    ...

# ✅ BETTER
def process(data: Dict[str, Union[str, int]]) -> List[Message]:
    ...
```

### 5. Type Compatibility
Ensure types are compatible with Python 3.10+. Use typing module imports.

```python
# ✅ CORRECT
from typing import List, Dict, Optional

# ❌ AVOID in 3.10 without typing import
def func() -> list[str]:  # Works but prefer typing.List
    ...
```

## Verification

All code must pass strict mypy checking:

```bash
python -m mypy src/
```

Zero errors allowed before committing.
