#!/usr/bin/env bash
set -Eeuo pipefail
[[ ${EUID:-$(id -u)} -eq 0 ]] || { echo "Run as root" >&2; exit 1; }
src="${1:?Usage: restore-backup.sh /var/backups/security-waf/TIMESTAMP}"
[[ -d "$src" ]] || { echo "Backup not found: $src" >&2; exit 1; }
for path in /etc/nginx /etc/modsecurity /etc/modsecurity.d /opt/owasp-crs; do
  if [[ -e "$src$path" ]]; then
    rm -rf "$path.restore-tmp"
    cp -a "$src$path" "$path.restore-tmp"
    rm -rf "$path"
    mv "$path.restore-tmp" "$path"
  fi
done
nginx -t
echo "Backup restored and validated. Run: systemctl reload nginx"
