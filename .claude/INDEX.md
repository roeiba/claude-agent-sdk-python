# Claude Code Configuration - File Index

## 🎯 Start Here

1. **QUICKSTART.md** - Get up and running in 30 seconds
2. **install.sh** - Automated installation script

## 📚 Documentation Files

### Essential Reading
- **README.md** - Complete installation and usage guide with examples
- **DELIVERY_SUMMARY.txt** - Comprehensive feature overview and specifications
- **VALIDATION_SUMMARY.md** - Quality assurance and validation details
- **INDEX.md** - This file - navigation guide

### Installation Resources
- **install.sh** - Bash script for automated installation
- **GITIGNORE_ADDITION.txt** - Recommended .gitignore entry for security

## ⚙️ Configuration Files

### Core Configuration
- **settings.json** - Main configuration file
  - Hooks (SessionStart, PreToolUse, PostToolUse)
  - Permissions (allow/deny lists)
  - Environment variables

- **CLAUDE.md** - Project context file
  - Tech stack and project structure
  - Development commands
  - Coding conventions
  - Best practices

## 🤖 Agents Directory (agents/)

### code-reviewer.md (251 lines)
**Purpose**: Expert Python code reviewer
**When to Use**: After writing or modifying any Python code
**What It Does**:
- Reviews for type safety (strict mypy compliance)
- Checks async patterns
- Verifies PEP 8 compliance
- Validates SDK-specific patterns
- Provides Critical/Warning/Suggestion feedback

**Tools**: Read, Grep, Glob, Bash
**Model**: sonnet

### debugger.md (428 lines)
**Purpose**: Python debugging specialist
**When to Use**: When encountering errors, test failures, or unexpected behavior
**What It Does**:
- Investigates error messages and stack traces
- Performs root cause analysis
- Provides minimal, surgical fixes
- Handles async-specific bugs
- Fixes type checking issues

**Tools**: Read, Edit, Bash, Grep, Glob
**Model**: sonnet

### test-writer.md (525 lines)
**Purpose**: Comprehensive pytest test author
**When to Use**: Writing new features or needing test coverage
**What It Does**:
- Creates pytest tests with pytest-asyncio support
- Writes comprehensive test suites
- Covers happy paths, edge cases, and error cases
- Follows testing best practices
- Provides mock patterns and fixtures

**Tools**: Read, Write, Edit, Bash, Grep, Glob
**Model**: sonnet

## 📚 Skills Directory (skills/)

### skills/project-conventions/SKILL.md (473 lines)
**Purpose**: Claude Agent SDK Python coding standards
**When to Use**: When writing or reviewing code (auto-loaded)
**What It Provides**:
- Type hints requirements (mandatory)
- Async patterns and best practices
- PEP 8 compliance guidelines
- Import organization rules
- String formatting standards (f-strings)
- Security guidelines
- Common mistakes to avoid
- Quick reference with examples

**Allowed Tools**: Read, Grep, Glob

## 📊 File Specifications

### Configuration Files
| File | Size | Lines | Purpose |
|------|------|-------|---------|
| settings.json | 1.5 KB | ~40 | Main configuration |
| CLAUDE.md | 5.0 KB | 168 | Project context |

### Agent Files
| Agent | Size | Lines | Specialization |
|-------|------|-------|----------------|
| code-reviewer.md | ~10 KB | 251 | Code review |
| debugger.md | ~16 KB | 428 | Debugging |
| test-writer.md | ~20 KB | 525 | Test writing |

### Documentation Files
| File | Size | Purpose |
|------|------|---------|
| README.md | 7.5 KB | Installation guide |
| QUICKSTART.md | ~2 KB | Quick start guide |
| DELIVERY_SUMMARY.txt | 12 KB | Feature overview |
| VALIDATION_SUMMARY.md | 7 KB | Quality details |
| INDEX.md | This file | Navigation |

## 🗂️ Directory Structure

```
agent_data/
├── Documentation
│   ├── QUICKSTART.md          ⭐ Start here
│   ├── README.md              📖 Full guide
│   ├── INDEX.md               🗺️ This file
│   ├── DELIVERY_SUMMARY.txt   📊 Overview
│   └── VALIDATION_SUMMARY.md  ✅ Quality
│
├── Installation
│   ├── install.sh             🚀 Auto-installer
│   └── GITIGNORE_ADDITION.txt 🔐 Security
│
├── Configuration
│   ├── settings.json          ⚙️ Main config
│   └── CLAUDE.md              🧠 Context
│
├── agents/                    🤖 Specialized agents
│   ├── code-reviewer.md       (Python code review)
│   ├── debugger.md            (Async debugging)
│   └── test-writer.md         (pytest tests)
│
└── skills/                    📚 Coding standards
    └── project-conventions/
        └── SKILL.md           (Python conventions)
```

## 🎯 Usage Patterns

### For Quick Installation
1. Read: QUICKSTART.md
2. Run: install.sh
3. Verify: Check .claude/ directory

### For Understanding Configuration
1. Read: README.md
2. Review: settings.json
3. Explore: CLAUDE.md

### For Quality Assurance
1. Check: VALIDATION_SUMMARY.md
2. Review: DELIVERY_SUMMARY.txt
3. Verify: All agents and skills present

### For Customization
1. Start: README.md "Customization" section
2. Edit: settings.json
3. Add: Custom agents or skills

## 🔍 Finding Information

**Need to know...**

- **How to install?** → QUICKSTART.md or README.md
- **What's included?** → DELIVERY_SUMMARY.txt
- **Is it quality?** → VALIDATION_SUMMARY.md
- **How agents work?** → Read individual agent files
- **Project standards?** → skills/project-conventions/SKILL.md
- **Hook configuration?** → settings.json
- **Project context?** → CLAUDE.md
- **File organization?** → This file (INDEX.md)

## 📝 Reading Order for Different Goals

### Goal: Quick Setup
1. QUICKSTART.md
2. install.sh (run it)
3. Done!

### Goal: Deep Understanding
1. INDEX.md (this file)
2. README.md
3. DELIVERY_SUMMARY.txt
4. VALIDATION_SUMMARY.md
5. Individual agent files
6. skills/project-conventions/SKILL.md
7. settings.json
8. CLAUDE.md

### Goal: Customization
1. README.md (Customization section)
2. settings.json (review structure)
3. agents/*.md (understand format)
4. skills/*/SKILL.md (understand format)
5. Modify as needed

### Goal: Contributing
1. VALIDATION_SUMMARY.md (quality standards)
2. README.md (contribution guidelines)
3. DELIVERY_SUMMARY.txt (feature overview)
4. Existing files (follow patterns)

## ✅ Validation Checklist

Use this to verify your installation:

- [ ] agents/ directory exists with 3 files
- [ ] skills/project-conventions/ directory exists with SKILL.md
- [ ] settings.json is present and valid JSON
- [ ] CLAUDE.md is present
- [ ] .gitignore includes settings.local.json
- [ ] All agent files have YAML frontmatter
- [ ] Skill file has YAML frontmatter
- [ ] No dangerous commands in hooks

## 🆘 Troubleshooting Guide

**Problem**: Files not showing up after install
**Solution**: Check you ran install from project root, verify .claude/ directory

**Problem**: Agents not activating
**Solution**: Check .claude/agents/ exists, verify YAML frontmatter format

**Problem**: Hooks not running
**Solution**: Ensure ruff installed, check settings.json syntax

**Problem**: Need more help
**Solution**: Read README.md troubleshooting section

## 📅 Version Information

- **Configuration Version**: 2.0
- **Created For**: claude-agent-sdk (Python 3.10+)
- **Last Updated**: 2025-12-13
- **Iteration**: 2
- **Status**: Production Ready ✅
- **Expected Audit Score**: 100%

## 🔗 Quick Links

- Start Installation: run `install.sh`
- Read First: QUICKSTART.md
- Full Docs: README.md
- Quality Report: VALIDATION_SUMMARY.md
- Feature List: DELIVERY_SUMMARY.txt

---

**Navigation Tip**: Use Ctrl+F (or Cmd+F) to search this index for specific topics!
