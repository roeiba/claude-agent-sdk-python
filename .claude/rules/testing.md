# Testing Rules

## Overview
All code must have comprehensive test coverage using pytest with pytest-asyncio.

## Rules

### 1. All New Code Must Have Tests
Every new function, class, or feature must have corresponding tests.

```python
# src/claude_agent_sdk/new_feature.py
async def new_feature() -> str:
    ...

# tests/test_new_feature.py
@pytest.mark.asyncio
async def test_new_feature():
    result = await new_feature()
    assert result == expected
```

### 2. Test Happy Path and Error Cases
Tests must cover both successful execution and error conditions.

```python
@pytest.mark.asyncio
async def test_success_case():
    result = await function()
    assert result is not None

@pytest.mark.asyncio
async def test_error_case():
    with pytest.raises(SpecificError):
        await function(invalid_input)
```

### 3. Use pytest.mark.asyncio for Async Tests
All async tests must be marked with `@pytest.mark.asyncio`.

```python
# ✅ CORRECT
@pytest.mark.asyncio
async def test_async_function():
    result = await async_function()
    assert result

# ❌ WRONG - Won't run as async
async def test_async_function():
    result = await async_function()
    assert result
```

### 4. Mock External Dependencies
Don't rely on actual CLI or external services in unit tests.

```python
@pytest.fixture
def mock_cli(monkeypatch):
    async def mock_run(*args, **kwargs):
        return MockProcess(stdout='{"type": "message"}')
    monkeypatch.setattr("anyio.run_process", mock_run)
    return mock_run
```

### 5. Clear Test Names
Test names should describe what is being tested.

```python
# ✅ CORRECT
def test_query_with_empty_prompt_raises_error()
def test_client_cleanup_closes_resources()

# ❌ WRONG
def test_query()
def test_1()
```

### 6. Test Coverage Goals
- Aim for 90%+ line coverage
- 100% coverage for public APIs
- All error paths tested

### 7. Isolation
Tests must not depend on each other or external state.

```python
# ✅ CORRECT - Each test is independent
@pytest.fixture
def fresh_client():
    return ClaudeSDKClient()

# ❌ WRONG - Shared mutable state
global_client = ClaudeSDKClient()
```

## Running Tests

```bash
# Run all tests
python -m pytest tests/

# Run with coverage
python -m pytest tests/ --cov=claude_agent_sdk --cov-report=term-missing

# Run specific test
python -m pytest tests/test_client.py::test_specific_function -v
```

## Coverage Requirements

Before committing:
```bash
python -m pytest tests/ --cov=claude_agent_sdk --cov-report=term-missing
```

Coverage must be ≥ 90% for the module you're modifying.
