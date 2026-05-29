#!/usr/bin/env python3
import subprocess
import sys

checks = [
    ("hermes-gateway", "systemctl is-active hermes-gateway.service", "active"),
]

bad = []
for name, cmd, expected in checks:
    p = subprocess.run(cmd, shell=True, capture_output=True, text=True)
    out = (p.stdout + p.stderr).strip()
    if expected not in out:
        bad.append(f"{name}: {out or 'no-output'}")

if bad:
    print("[WATCHDOG] Issues detected:")
    for b in bad:
        print(f"- {b}")
    sys.exit(0)
