#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="${1:-$HOME/agent-extensions}"
TARGET="$BASE_DIR/codex-plus-hermes-team"

mkdir -p "$BASE_DIR"

if [ -d "$TARGET/.git" ]; then
  git -C "$TARGET" fetch --all --prune
  git -C "$TARGET" pull --ff-only
else
  git clone https://github.com/AlekseiUL/codex-plus-hermes-team.git "$TARGET"
fi

if command -v npm >/dev/null 2>&1; then
  cd "$TARGET"
  npm install --silent
  npm test --silent || true
fi

echo "[ok] codex-plus-hermes-team ready at: $TARGET"
echo "[hint] run README steps in that repo to wire MCP bridge into your Codex/Hermes stack"
