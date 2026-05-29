#!/usr/bin/env bash
set -euo pipefail

ARCHIVE_PATH="${1:-}"
TARGET_PATH="${2:-$HOME/knowledge}"

if [ -z "$ARCHIVE_PATH" ]; then
  echo "usage: bash bootstrap/restore-obsidian.sh /absolute/path/to/openclaw_knowledge_*.tar.gz [target_path]"
  exit 1
fi

if [ ! -f "$ARCHIVE_PATH" ]; then
  echo "archive not found: $ARCHIVE_PATH"
  exit 1
fi

mkdir -p "$TARGET_PATH"
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

tar -xzf "$ARCHIVE_PATH" -C "$TMP_DIR"
# expected archive layout: knowledge/...
if [ -d "$TMP_DIR/knowledge" ]; then
  rsync -a --delete "$TMP_DIR/knowledge/" "$TARGET_PATH/"
else
  # fallback: extract root as vault
  rsync -a --delete "$TMP_DIR/" "$TARGET_PATH/"
fi

mkdir -p "$HOME/.hermes"
if [ ! -f "$HOME/.hermes/.env" ]; then
  cp -f "$(dirname "$0")/../templates/.env.example" "$HOME/.hermes/.env"
fi
if grep -q '^OBSIDIAN_VAULT_PATH=' "$HOME/.hermes/.env"; then
  sed -i "s|^OBSIDIAN_VAULT_PATH=.*|OBSIDIAN_VAULT_PATH=$TARGET_PATH|" "$HOME/.hermes/.env"
else
  printf '\nOBSIDIAN_VAULT_PATH=%s\n' "$TARGET_PATH" >> "$HOME/.hermes/.env"
fi

echo "[ok] Obsidian vault restored to: $TARGET_PATH"
echo "[ok] ~/.hermes/.env updated: OBSIDIAN_VAULT_PATH=$TARGET_PATH"
find "$TARGET_PATH" -maxdepth 2 -type f -name '*.md' | wc -l | awk '{print "[ok] markdown notes:",$1}'
