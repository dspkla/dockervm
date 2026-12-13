#!/usr/bin/env bash
set -euo pipefail

echo "=== [dockervm] CIS Docker & Host Security Audit ==="

FAILURES=0

check_file_contains() {
  local file="$1"
  local pattern="$2"
  local desc="$3"
  if [[ -f "$file" ]] && grep -qE "$pattern" "$file"; then
    echo "[PASS] $desc"
  else
    echo "[FAIL] $desc (missing $pattern in $file)"
    FAILURES=$((FAILURES + 1))
  fi
}

check_file_contains "/etc/docker/daemon.json" '"icc"\s*:\s*false' "CIS 2.1 - Restrict inter-container network traffic (icc: false)"
check_file_contains "/etc/docker/daemon.json" '"live-restore"\s*:\s*true' "CIS 2.14 - Enable live restore"
check_file_contains "/etc/docker/daemon.json" '"no-new-privileges"\s*:\s*true' "CIS 2.18 - Restrict containers from acquiring new privileges"
check_file_contains "/etc/docker/daemon.json" '"userns-remap"' "CIS 2.8 - Enable user namespace support"
check_file_contains "/etc/ssh/sshd_config" '^PermitRootLogin\s+no' "Host SSH - Disable root login"

echo "=== Audit Summary: ${FAILURES} failures ==="
if [[ "$FAILURES" -gt 0 ]]; then
  exit 1
fi
