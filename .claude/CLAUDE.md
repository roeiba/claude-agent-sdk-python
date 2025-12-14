# Claude Agent SDK for Python

Python SDK for building AI agents powered by Claude. This SDK enables developers to programmatically interact with Claude Code and create custom tools, hooks, and conversational agents.

## Tech Stack

- **Language**: Python 3.10+
- **Core Dependencies**:
  - anyio (async runtime - supports both asyncio and trio)
  - mcp (Model Context Protocol for tool integration)
  - typing_extensions (Python 3.10 compatibility)
- **Dev Tools**: pytest, mypy (strict mode), ruff, pytest-asyncio
- **Build System**: hatchling

## Project Structure

```
src/claude_agent_sdk/
├── __init__.py           # Public API exports
├── client.py             # ClaudeSDKClient for interactive conversations
├── query.py              # Simple query() function for one-shot queries
├── types.py              # Type definitions and data models
├── _errors.py            # Exception hierarchy (all inherit from ClaudeSDKError)
├── _version.py           # Package version
├── _cli_version.py       # Bundled CLI version
└── _internal/            # Internal implementation (not public API)
    ├── client.py         # Internal client implementation
    ├── query.py          # Internal query implementation
    ├── message_parser.py # Message parsing logic
    └── transport/        # CLI subprocess communication
        └── subprocess_cli.py

tests/                    # Comprehensive test suite (pytest + pytest-asyncio)
├── test_client.py        # ClaudeSDKClient tests
├── test_query.py         # query() function tests
├── test_types.py         # Type validation tests
├── test_errors.py        # Error handling tests
└── conftest.py           # Shared fixtures

examples/                 # Usage examples
├── quick_start.py        # Basic usage
├── streaming_mode.py     # ClaudeSDKClient examples
├── hooks.py              # Hook examples
└── mcp_calculator.py     # Custom tool examples

scripts/                  # Build and development scripts
├── build_wheel.py        # Build wheels with bundled CLI
└── initial-setup.sh      # Install git hooks
```

## Development Commands

```bash
# Run all tests
python -m pytest tests/
# Run specific test file
python -m pytest tests/test_client.py
# Run with coverage
python -m pytest tests/ --cov=claude_agent_sdk --cov-report=html

# Lint and auto-fix issues
python -m ruff check src/ tests/ --fix
# Format code
python -m ruff format src/ tests/

# Type checking (strict mode enabled)
python -m mypy src/

# Build wheel with bundled CLI
python scripts/build_wheel.py

# Install git hooks (runs lint checks before push)
./scripts/initial-setup.sh
```

## Coding Conventions

### Type Safety (MANDATORY)

- **All functions must have complete type hints** (parameters + return type)
- **Strict mypy configuration** - no implicit Optional, no untyped defs
- **Parameterize generics**: Use `List[str]` not `list`, `Dict[str, Any]` not `dict`
- **No use of `Any`** without clear justification
- Use `typing_extensions` for Python 3.10 compatibility when needed

```python
# ✅ CORRECT
async def query(
    prompt: str,
    options: Optional[ClaudeAgentOptions] = None
) -> AsyncIterator[Message]:
    ...

# ❌ WRONG - Missing return type
async def query(prompt: str, options=None):
    ...
```

### Async Patterns (CRITICAL)

- **Always await async functions** - no forgotten `await` keywords
- **Use async context managers** (`async with`) for resource management
- **No blocking I/O in async functions** - use anyio alternatives
- **Properly handle AsyncIterator** - always consume with `async for`
- **Compatible with anyio** - works with both asyncio and trio backends

```python
# ✅ CORRECT
async with ClaudeSDKClient(options=options) as client:
    await client.query("test")
    async for message in client.receive_response():
        process(message)

# ❌ WRONG - Not using context manager, forgot await
client = ClaudeSDKClient(options=options)
client.query("test")  # Forgot await!
```

### Code Style (PEP 8)

- **Line length**: 88 characters (Black/Ruff default)
- **Imports**: Group into stdlib, third-party, first-party (auto-sorted by ruff)
- **File operations**: Use pathlib, not os.path (enforced by PTH rules)
- **String formatting**: Use f-strings, not % or .format()
- **Naming**: snake_case (functions), PascalCase (classes), UPPER_CASE (constants)

### Error Handling

- **All SDK errors inherit from `ClaudeSDKError`**
- **Use specific exceptions**: `CLINotFoundError`, `ProcessError`, etc.
- **Always provide helpful error messages**
- **Catch specific exceptions**, not broad Exception

```python
try:
    result = await query("test")
except CLINotFoundError:
    print("Please install Claude Code CLI")
except ProcessError as e:
    print(f"CLI process failed with code: {e.exit_code}")
```

### Testing Requirements

- **pytest with pytest-asyncio** - all async tests need `@pytest.mark.asyncio`
- **Comprehensive coverage** - aim for 90%+ line coverage
- **Test all error paths** - don't just test happy paths
- **Async tests must be async** - use fixtures properly
- **Mock external dependencies** - don't rely on actual CLI in unit tests

```python
@pytest.mark.asyncio
async def test_query_basic():
    """Test basic query functionality."""
    results = []
    async for message in query("test"):
        results.append(message)
    assert len(results) > 0
```

## Key Components

### query() Function
Simple async function for one-off queries. Returns `AsyncIterator[Message]`.

```python
async for message in query(prompt="What is 2+2?"):
    if isinstance(message, AssistantMessage):
        for block in message.content:
            if isinstance(block, TextBlock):
                print(block.text)
```

### ClaudeSDKClient
Advanced client supporting:
- **Bidirectional conversations** - multi-turn interactions
- **Custom tools** (SDK MCP servers) - Python functions as tools
- **Hooks** for automation - PreToolUse, PostToolUse, SessionStart, Stop
- **Session management** - proper async context manager cleanup

### Custom Tools (SDK MCP Servers)
Define tools as Python functions using the `@tool` decorator. These run **in-process** (no subprocess overhead) as SDK MCP servers.

```python
@tool("greet", "Greet a user", {"name": str})
async def greet_user(args):
    return {"content": [{"type": "text", "text": f"Hello, {args['name']}!"}]}

server = create_sdk_mcp_server("tools", version="1.0.0", tools=[greet_user])
options = ClaudeAgentOptions(
    mcp_servers={"tools": server},
    allowed_tools=["mcp__tools__greet"]
)
```

### Hooks
Python functions invoked at specific lifecycle points:
- **SessionStart**: When Claude Code session begins
- **PreToolUse**: Before tool execution (can deny permission)
- **PostToolUse**: After tool completes
- **Stop**: When session ends

```python
async def check_bash_command(input_data, tool_use_id, context):
    if "rm -rf" in input_data["tool_input"].get("command", ""):
        return {
            "hookSpecificOutput": {
                "permissionDecision": "deny",
                "permissionDecisionReason": "Dangerous command blocked"
            }
        }
    return {}
```

## Important Notes

### CLI Bundling
- Claude Code CLI is **bundled with the package**
- Each platform gets a **platform-specific wheel** (macOS, Linux, Windows)
- Build script handles CLI download and bundling automatically
- Users can override with custom CLI path if needed

### Async Programming
- **All SDK functions are async** - requires `await`
- **anyio backend** - compatible with both asyncio and trio
- **Use `async with`** for proper resource cleanup
- **Never block the event loop** - no synchronous I/O

### Error Hierarchy
```
ClaudeSDKError (base)
├── CLINotFoundError    # Claude Code not installed
├── CLIConnectionError  # Connection/communication issues
├── ProcessError        # CLI process failed (has exit_code)
└── CLIJSONDecodeError  # Response parsing failed
```

### Version Management
- Package version: `pyproject.toml` + `_version.py`
- CLI version: Tracked separately in `_cli_version.py`
- CHANGELOG.md: Documents all changes (auto-generated on release)

## Common Patterns

### Resource Management
Always use async context managers for proper cleanup:

```python
async with ClaudeSDKClient(options=options) as client:
    await client.query("test")
    # Client automatically closed on exit
```

### Error Recovery
Catch specific exceptions and provide actionable feedback:

```python
try:
    async for msg in query("test"):
        process(msg)
except CLINotFoundError:
    print("Install: curl -fsSL https://claude.ai/install.sh | bash")
except ProcessError as e:
    print(f"CLI failed with exit code: {e.exit_code}")
    print(f"Error: {e}")
```

### Tool Definition
Keep tools focused, well-typed, and documented:

```python
@tool(
    name="calculate",
    description="Perform arithmetic calculation",
    input_schema={"expression": str}
)
async def calculate(args: dict) -> dict:
    """Evaluate a mathematical expression."""
    result = eval(args["expression"])  # In practice, use safe parser!
    return {
        "content": [{"type": "text", "text": f"Result: {result}"}]
    }
```

## Security Best Practices

1. **Never commit secrets** - use environment variables
2. **Validate all user input** - check bounds, types, formats
3. **Be careful with shell commands** - avoid injection vulnerabilities
4. **SDK MCP servers run in-process** - security implications for custom tools
5. **File path validation** - ensure paths are safe before file operations

## Testing Strategy

- **Unit tests**: Individual functions in isolation
- **Integration tests**: Components working together
- **Async tests**: All async paths properly tested
- **Error handling tests**: All error conditions covered
- **Type tests**: Verify type annotations are correct
- **Mock external dependencies**: Don't rely on actual CLI for unit tests

## Release Process

1. Trigger GitHub Actions workflow with version + CLI version
2. Platform-specific wheels built automatically (macOS, Linux, Windows)
3. Release PR created with version updates
4. Review, merge, and package publishes to PyPI

## Git Workflow

- **Pre-push hook**: Runs linting checks automatically
- **Skip hook**: Use `git push --no-verify` if needed (rarely)
- **Commit messages**: Clear, descriptive, present tense
- **All checks must pass** before merging to main

## Quick Reference

### Run All Quality Checks
```bash
# The three critical checks before committing:
python -m ruff check src/ tests/ --fix  # Lint
python -m ruff format src/ tests/       # Format
python -m mypy src/                     # Type check
python -m pytest tests/                 # Test
```

### Common Issues

**Issue**: "coroutine was never awaited"
**Fix**: Add `await` before async function call

**Issue**: mypy error "Missing return type"
**Fix**: Add return type hint to function signature

**Issue**: "Blocking call in async function"
**Fix**: Use anyio alternatives (e.g., `anyio.sleep()` not `time.sleep()`)

**Issue**: Test failing with async error
**Fix**: Add `@pytest.mark.asyncio` decorator to async test

## Need Help?

- **Documentation**: https://docs.anthropic.com/en/docs/claude-code/sdk
- **Examples**: Check `examples/` directory
- **Tests**: Look at `tests/` for usage patterns
- **Issues**: https://github.com/anthropics/claude-agent-sdk-python/issues
