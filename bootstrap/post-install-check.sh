#!/usr/bin/env bash
set -euo pipefail

hermes --version
python3 "$HOME/.hermes/scripts/hermes_stack_watchdog.py" || true

echo "[ok] post-install checks done"
