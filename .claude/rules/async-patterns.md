# Async Patterns Rules

## Overview
This project uses async/await extensively. All async code must follow best practices and be compatible with anyio (asyncio and trio backends).

## Rules

### 1. Always Await Async Functions
Never call an async function without await.

```python
# ✅ CORRECT
result = await async_function()

# ❌ WRONG - Returns coroutine object!
result = async_function()
```

### 2. Use Async Context Managers
Use `async with` for resource management.

```python
# ✅ CORRECT
async with ClaudeSDKClient() as client:
    await client.query("test")

# ❌ WRONG - Resource leak
client = ClaudeSDKClient()
await client.query("test")
```

### 3. No Blocking I/O in Async Functions
Never use synchronous I/O operations in async functions.

```python
# ✅ CORRECT
async with await anyio.open_file(path) as f:
    content = await f.read()

# ❌ WRONG - Blocks event loop!
with open(path) as f:
    content = f.read()
```

### 4. Proper AsyncIterator Handling
Always consume AsyncIterator with async for.

```python
# ✅ CORRECT
async for message in query("test"):
    process(message)

# ❌ WRONG - Not consumed
iterator = query("test")
```

### 5. Anyio Compatibility
Use anyio primitives for async operations to support both asyncio and trio.

```python
# ✅ CORRECT
await anyio.sleep(1.0)

# ❌ WRONG - asyncio specific
import asyncio
await asyncio.sleep(1.0)
```

### 6. Error Handling in Async Context
Properly handle errors in async contexts.

```python
# ✅ CORRECT
try:
    async with resource:
        await operation()
except SpecificError:
    await cleanup()
```

## Common Pitfalls

- Forgetting `await` keyword
- Using `time.sleep()` instead of `anyio.sleep()`
- Using `open()` instead of `anyio.open_file()`
- Not using async context managers
- Blocking the event loop with CPU-intensive operations

## Verification

Run tests with async warnings enabled:

```bash
python -X dev -m pytest tests/
```
