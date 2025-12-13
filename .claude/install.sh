#!/bin/bash
# Installation script for Claude Code configuration
# Usage: ./install.sh

set -e

echo "🚀 Installing Claude Code configuration for claude-agent-sdk..."
echo ""

# Check if we're in the right directory
if [ ! -f "pyproject.toml" ]; then
    echo "❌ Error: pyproject.toml not found. Please run this script from the project root."
    exit 1
fi

# Check if .claude directory exists
if [ ! -d ".claude" ]; then
    echo "📁 Creating .claude directory..."
    mkdir -p .claude
fi

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "📋 Installing configuration files..."

# Copy agents
if [ -d "$SCRIPT_DIR/agents" ]; then
    echo "  - Installing agents..."
    cp -r "$SCRIPT_DIR/agents" .claude/
    echo "    ✅ 3 agents installed (code-reviewer, debugger, test-writer)"
else
    echo "    ⚠️  agents directory not found"
fi

# Copy skills
if [ -d "$SCRIPT_DIR/skills" ]; then
    echo "  - Installing skills..."
    cp -r "$SCRIPT_DIR/skills" .claude/
    echo "    ✅ 1 skill installed (project-conventions)"
else
    echo "    ⚠️  skills directory not found"
fi

# Copy settings.json (with backup if exists)
if [ -f "$SCRIPT_DIR/settings.json" ]; then
    if [ -f ".claude/settings.json" ]; then
        echo "  - Backing up existing settings.json to settings.json.backup..."
        cp .claude/settings.json .claude/settings.json.backup
        echo "    ℹ️  You may want to manually merge the configurations"
    fi
    echo "  - Installing settings.json..."
    cp "$SCRIPT_DIR/settings.json" .claude/
    echo "    ✅ settings.json installed"
else
    echo "    ⚠️  settings.json not found"
fi

# Copy CLAUDE.md (with backup if exists)
if [ -f "$SCRIPT_DIR/CLAUDE.md" ]; then
    if [ -f ".claude/CLAUDE.md" ]; then
        echo "  - Backing up existing CLAUDE.md to CLAUDE.md.backup..."
        cp .claude/CLAUDE.md .claude/CLAUDE.md.backup
    fi
    echo "  - Installing CLAUDE.md..."
    cp "$SCRIPT_DIR/CLAUDE.md" .claude/
    echo "    ✅ CLAUDE.md installed"
else
    echo "    ⚠️  CLAUDE.md not found"
fi

# Add .gitignore entry if not already present
if [ -f ".gitignore" ]; then
    if ! grep -q "settings.local.json" .gitignore; then
        echo ""
        echo "📝 Adding .gitignore entry..."
        echo "" >> .gitignore
        echo "# Claude Code local settings" >> .gitignore
        echo ".claude/settings.local.json" >> .gitignore
        echo "    ✅ .gitignore updated"
    else
        echo ""
        echo "    ℹ️  .gitignore already contains settings.local.json"
    fi
else
    echo ""
    echo "    ⚠️  .gitignore not found"
fi

echo ""
echo "✅ Installation complete!"
echo ""
echo "📚 Configuration installed:"
echo "   - 3 specialized agents (code-reviewer, debugger, test-writer)"
echo "   - 1 comprehensive skill (project-conventions)"
echo "   - settings.json with hooks and permissions"
echo "   - CLAUDE.md project context"
echo ""
echo "🔍 Verify installation:"
echo "   ls -la .claude/agents/"
echo "   ls -la .claude/skills/"
echo "   cat .claude/settings.json"
echo ""
echo "🚀 Next steps:"
echo "   1. Review .claude/settings.json and customize if needed"
echo "   2. Start Claude Code: claude"
echo "   3. Try: 'What agents are available?'"
echo "   4. Write some code and watch the agents work!"
echo ""
echo "📖 For more information, see: agent_data/README.md"
echo ""
