#!/bin/bash
# ReactBits Claude Code Skill — Linux/macOS/WSL Installer
set -e

echo -e "\033[36m=== ReactBits Claude Code Skill ===\033[0m"

# 1. Install MCP server
echo -e "\033[33m[1/3] Installing ReactBits MCP Server...\033[0m"
npm install -g reactbits-dev-mcp-server || {
    echo -e "\033[31mMCP install failed. Check that npm is installed.\033[0m"
    exit 1
}

# 2. Copy skill
echo -e "\033[33m[2/3] Installing Skill...\033[0m"
SKILL_DIR="$HOME/.claude/skills/reactbits"
mkdir -p "$SKILL_DIR"
cp "$(dirname "$0")/.claude/skills/reactbits/SKILL.md" "$SKILL_DIR/"

# 3. Copy MCP config (don't overwrite)
echo -e "\033[33m[3/3] Configuring global MCP...\033[0m"
if [ -f "$HOME/.claude/.mcp.json" ]; then
    echo "  Existing .mcp.json found, skipping"
else
    cp "$(dirname "$0")/.mcp.json" "$HOME/.claude/"
fi

echo ""
echo -e "\033[32m=== Done! ===\033[0m"
echo "Restart Claude Code, then type /reactbits or say '搜一个背景组件'"
echo "GitHub: https://github.com/hwj23016021425/reactbits-claude-skill"
