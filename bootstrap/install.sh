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
mkdir -p "$HOME/.hermes/scripts"
cp -f "$(dirname "$0")/../scripts/hermes_stack_watchdog.py" "$HOME/.hermes/scripts/hermes_stack_watchdog.py"
chmod +x "$HOME/.hermes/scripts/hermes_stack_watchdog.py"

echo "[ok] base template installed"
