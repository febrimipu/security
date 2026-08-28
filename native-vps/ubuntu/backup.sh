#!/usr/bin/env bash
set -Eeuo pipefail
[[ ${EUID:-$(id -u)} -eq 0 ]] || { echo "Run as root" >&2; exit 1; }
ts="$(date -u +%Y%m%dT%H%M%SZ)"
dest="/var/backups/security-waf/$ts"
install -d -m 0700 "$dest"
for path in /etc/nginx /etc/modsecurity /etc/modsecurity.d /opt/owasp-crs; do
  if [[ -e "$path" ]]; then
    mkdir -p "$dest$(dirname "$path")"
    cp -a "$path" "$dest$path"
  fi
done
nginx -V >"$dest/nginx-version.txt" 2>&1 || true
nginx -T >"$dest/nginx-config.txt" 2>&1 || true
dpkg-query -W >"$dest/dpkg-packages.txt" 2>/dev/null || true
printf '%s\n' "$dest" > /var/backups/security-waf/LATEST
echo "Backup created: $dest"
