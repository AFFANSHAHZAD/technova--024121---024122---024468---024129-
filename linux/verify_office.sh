#!/usr/bin/env bash
set -euo pipefail

LOG_FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/module4_verify.log"

{
  echo "=== Module 4 Verification ($(date -u +"%Y-%m-%dT%H:%M:%SZ")) ==="
  echo "--- Task 1: Users & Groups ---"
  getent group staff devs guests || true
  id alice_staff bob_dev guest_user || true

  echo "--- Task 2: Shared Directories ---"
  ls -ld /srv/technova/shared/staff /srv/technova/shared/devs /srv/technova/shared/guests /srv/technova/web

  echo "--- Task 3: Nginx Status & HTTP Check ---"
  systemctl is-active nginx || true
  curl -s -o /dev/null -w "HTTP %{http_code}\n" http://127.0.0.1/ || true

  echo "--- Task 4: UFW Status ---"
  if command -v ufw >/dev/null 2>&1; then
    sudo ufw status verbose || true
  else
    echo "ufw not installed"
  fi
} | tee "$LOG_FILE"