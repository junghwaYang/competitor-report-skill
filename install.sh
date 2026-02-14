#!/bin/bash
set -e

# Competitor Report Skill Installer for Claude Code
# Installs: competitor-report, xlsx, docx skills

SKILLS_DIR="$HOME/.claude/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "================================================"
echo "  Competitor Report Skill - Installer"
echo "================================================"
echo ""

# Check if Claude Code skills directory exists
if [ ! -d "$HOME/.claude" ]; then
    echo "[!] ~/.claude directory not found."
    echo "    Please install Claude Code first: https://claude.ai/code"
    exit 1
fi

# Create skills directory if needed
mkdir -p "$SKILLS_DIR"

# Skills to install
SKILLS=("competitor-report" "xlsx" "docx")

echo "[*] Installing skills to: $SKILLS_DIR"
echo ""

for skill in "${SKILLS[@]}"; do
    SOURCE="$SCRIPT_DIR/skills/$skill"
    TARGET="$SKILLS_DIR/$skill"

    if [ ! -d "$SOURCE" ]; then
        echo "[!] Source not found: $SOURCE (skipping)"
        continue
    fi

    if [ -d "$TARGET" ]; then
        echo "[?] $skill already exists. Overwrite? (y/N) "
        read -r response
        if [[ ! "$response" =~ ^[Yy]$ ]]; then
            echo "    Skipped: $skill"
            continue
        fi
        rm -rf "$TARGET"
    fi

    cp -r "$SOURCE" "$TARGET"
    echo "[+] Installed: $skill"
done

echo ""
echo "================================================"
echo "  Installation Complete!"
echo "================================================"
echo ""
echo "Installed skills:"
for skill in "${SKILLS[@]}"; do
    if [ -d "$SKILLS_DIR/$skill" ]; then
        echo "  [OK] $skill"
    fi
done
echo ""
echo "Next steps:"
echo "  1. Restart Claude Code"
echo "  2. Say: \"경쟁사 분석 보고서 만들어줘\""
echo ""
echo "Optional: Configure Google Docs/Sheets MCP for"
echo "Google output format (see README.md for details)."
echo ""
