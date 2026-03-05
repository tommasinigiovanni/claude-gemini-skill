#!/bin/bash
set -e

CLAUDE_DIR="$HOME/.claude"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# --- Uninstall ---
if [ "$1" = "--uninstall" ]; then
  echo "Removing /gemini skill..."
  rm -f "$CLAUDE_DIR/commands/gemini.md"
  rm -f "$CLAUDE_DIR/bin/gemini-clean"
  rm -f "$CLAUDE_DIR/gemini-prompt.md"
  echo "Done. Restart Claude Code to apply."
  exit 0
fi

# --- Prerequisites ---
if ! command -v gemini &>/dev/null; then
  echo "Error: 'gemini' CLI not found."
  echo "Install it with: npm install -g @google/gemini-cli"
  echo "Then set your API key: export GEMINI_API_KEY=your-key"
  exit 1
fi

if ! command -v jq &>/dev/null; then
  echo "Warning: 'jq' not found. Install it for cleaner output:"
  echo "  brew install jq  (macOS)"
  echo "  apt install jq   (Linux)"
fi

if [[ "$OSTYPE" == darwin* ]] && ! command -v pngpaste &>/dev/null; then
  echo "Warning: 'pngpaste' not found. Clipboard image capture won't work."
  echo "  brew install pngpaste"
fi

# --- Install ---
mkdir -p "$CLAUDE_DIR/commands" "$CLAUDE_DIR/bin"

cp "$SCRIPT_DIR/commands/gemini.md" "$CLAUDE_DIR/commands/gemini.md"
cp "$SCRIPT_DIR/bin/gemini-clean"   "$CLAUDE_DIR/bin/gemini-clean"
cp "$SCRIPT_DIR/gemini-prompt.md"   "$CLAUDE_DIR/gemini-prompt.md"

chmod +x "$CLAUDE_DIR/bin/gemini-clean"

echo "Skill /gemini installed successfully."
echo "Restart Claude Code and use: /gemini <your request>"
