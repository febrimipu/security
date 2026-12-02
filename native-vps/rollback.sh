#!/usr/bin/env bash
set -Eeuo pipefail
[[ ${EUID:-$(id -u)} -eq 0 ]] || { echo "Run as root" >&2; exit 1; }
PREV="$(cat /opt/owasp-crs/.previous 2>/dev/null || true)"
[[ -n "$PREV" && -d "$PREV" ]] || { echo "No valid previous release" >&2; exit 1; }
CURRENT="$(readlink -f /opt/owasp-crs/current)"
ln -sfn "$PREV" /opt/owasp-crs/current
if nginx -t; then
  systemctl reload nginx
  printf '%s\n' "$CURRENT" > /opt/owasp-crs/.previous
  echo "Rolled back to $PREV"
else
  ln -sfn "$CURRENT" /opt/owasp-crs/current
  exit 1
fi
