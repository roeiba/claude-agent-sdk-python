#!/bin/bash
# Installation script for Claude Code configuration
# For claude-agent-sdk project

set -e

echo "🚀 Installing Claude Code configuration for claude-agent-sdk"
echo

# Check if .claude directory exists
if [ ! -d ".claude" ]; then
    echo "📁 Creating .claude directory..."
    mkdir -p .claude
fi

# Check if we're in the right directory
if [ ! -f "pyproject.toml" ]; then
    echo "❌ Error: pyproject.toml not found. Are you in the project root?"
    exit 1
fi

# Backup existing configuration if present
if [ -f ".claude/settings.json" ]; then
    echo "💾 Backing up existing configuration to .claude/settings.json.backup..."
    cp .claude/settings.json .claude/settings.json.backup
fi

# Copy configuration files
echo "📋 Copying configuration files..."

# Determine the source directory
if [ -d "agent_data" ]; then
    SOURCE_DIR="agent_data"
elif [ -d "../agent_data" ]; then
    SOURCE_DIR="../agent_data"
else
    echo "❌ Error: agent_data directory not found"
    exit 1
fi

# Copy all files except README and install script
echo "  - settings.json"
cp "$SOURCE_DIR/settings.json" .claude/

echo "  - CLAUDE.md"
cp "$SOURCE_DIR/CLAUDE.md" .claude/

echo "  - agents/"
mkdir -p .claude/agents
cp "$SOURCE_DIR/agents/"*.md .claude/agents/

echo "  - skills/"
mkdir -p .claude/skills/project-conventions
cp "$SOURCE_DIR/skills/project-conventions/SKILL.md" .claude/skills/project-conventions/

echo "  - commands/"
mkdir -p .claude/commands
cp "$SOURCE_DIR/commands/"*.md .claude/commands/

echo "  - rules/"
mkdir -p .claude/rules
cp "$SOURCE_DIR/rules/"*.md .claude/rules/

# Update .gitignore
echo
echo "📝 Updating .gitignore..."
if [ -f ".gitignore" ]; then
    # Check if entries already exist
    if ! grep -q ".claude/settings.local.json" .gitignore; then
        echo "  - Adding .claude/settings.local.json"
        echo "" >> .gitignore
        echo "# Claude Code local settings" >> .gitignore
        echo ".claude/settings.local.json" >> .gitignore
    fi

    if ! grep -q ".claude/sessions/" .gitignore; then
        echo "  - Adding .claude/sessions/"
        echo ".claude/sessions/" >> .gitignore
    fi

    if ! grep -q ".claude/cache/" .gitignore; then
        echo "  - Adding .claude/cache/"
        echo ".claude/cache/" >> .gitignore
    fi

    echo "  ✅ .gitignore updated"
else
    echo "  ⚠️  Warning: .gitignore not found, skipping"
fi

# Verify installation
echo
echo "🔍 Verifying installation..."

verify_file() {
    if [ -f "$1" ]; then
        echo "  ✅ $1"
        return 0
    else
        echo "  ❌ $1 (missing)"
        return 1
    fi
}

all_good=true

verify_file ".claude/settings.json" || all_good=false
verify_file ".claude/CLAUDE.md" || all_good=false
verify_file ".claude/agents/debugger.md" || all_good=false
verify_file ".claude/agents/test-writer.md" || all_good=false
verify_file ".claude/agents/code-reviewer.md" || all_good=false
verify_file ".claude/skills/project-conventions/SKILL.md" || all_good=false
verify_file ".claude/commands/commit.md" || all_good=false
verify_file ".claude/commands/test.md" || all_good=false
verify_file ".claude/commands/lint.md" || all_good=false
verify_file ".claude/rules/type-safety.md" || all_good=false
verify_file ".claude/rules/async-patterns.md" || all_good=false
verify_file ".claude/rules/testing.md" || all_good=false

echo
if [ "$all_good" = true ]; then
    echo "✅ Installation complete!"
    echo
    echo "🎉 Next steps:"
    echo "  1. Start Claude Code in this directory"
    echo "  2. Try a slash command: /test"
    echo "  3. Use an agent: /task debugger 'test configuration'"
    echo "  4. Load a skill: /skill project-conventions"
    echo
    echo "📚 See .claude/README.md for full documentation (copied to agent_data/README.md)"
else
    echo "⚠️  Installation completed with some issues. Please check the missing files."
    exit 1
fi
