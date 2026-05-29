#!/usr/bin/env bash
set -euo pipefail

if ! command -v hermes >/dev/null 2>&1; then
  curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash
fi

mkdir -p "$HOME/.hermes"
cp -f "$(dirname "$0")/../templates/config.yaml" "$HOME/.hermes/config.yaml"
cp -f "$(dirname "$0")/../templates/AGENTS.md" "$HOME/.hermes/AGENTS.md"
cp -f "$(dirname "$0")/../templates/USER.md" "$HOME/.hermes/USER.md"
cp -f "$(dirname "$0")/../templates/MEMORY.md" "$HOME/.hermes/MEMORY.md"

# seed .env with Obsidian convention if missing
if [ ! -f "$HOME/.hermes/.env" ]; then
  cp -f "$(dirname "$0")/../templates/.env.example" "$HOME/.hermes/.env"
fi

mkdir -p "$HOME/.hermes/scripts"
cp -f "$(dirname "$0")/../scripts/hermes_stack_watchdog.py" "$HOME/.hermes/scripts/hermes_stack_watchdog.py"
chmod +x "$HOME/.hermes/scripts/hermes_stack_watchdog.py"

# default vault path (same convention as existing Hermes contour)
mkdir -p "$HOME/knowledge"
if ! grep -q '^OBSIDIAN_VAULT_PATH=' "$HOME/.hermes/.env" 2>/dev/null; then
  printf '\nOBSIDIAN_VAULT_PATH=%s\n' "$HOME/knowledge" >> "$HOME/.hermes/.env"
fi

echo "[ok] base template installed"
echo "[ok] OBSIDIAN_VAULT_PATH set to $HOME/knowledge (in ~/.hermes/.env)"
