#!/usr/bin/env bash
set -Eeuo pipefail
[[ ${EUID:-$(id -u)} -eq 0 ]] || { echo "Run as root" >&2; exit 1; }
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="$(tr -d '[:space:]' < "$ROOT/VERSION")"
SRC="$ROOT/vendor/coreruleset-$VERSION"
DEST="/opt/owasp-crs/releases/$VERSION"
LOCAL="/etc/modsecurity.d/local"
[[ -d "$SRC/rules" && -f "$SRC/crs-setup.conf.example" ]] || { echo "Invalid CRS source: $SRC" >&2; exit 1; }
install -d /opt/owasp-crs/releases "$LOCAL" /etc/nginx/modsec /var/log/modsecurity
if [[ -e /opt/owasp-crs/current ]]; then
  readlink -f /opt/owasp-crs/current > /opt/owasp-crs/.previous || true
fi
rm -rf "$DEST.tmp"
cp -a "$SRC" "$DEST.tmp"
cp "$DEST.tmp/crs-setup.conf.example" "$DEST.tmp/crs-setup.conf"
rm -rf "$DEST"
mv "$DEST.tmp" "$DEST"
ln -sfn "$DEST" /opt/owasp-crs/current
for f in modsecurity-override.conf crs-setup-local.conf exclusions-before.conf exclusions-after.conf custom-rules.conf; do
  [[ -e "$LOCAL/$f" ]] || install -m 0644 "$ROOT/shared/$f" "$LOCAL/$f"
done
install -m 0644 "$ROOT/native-vps/main.conf" /etc/nginx/modsec/main.conf
nginx -t
systemctl reload nginx
echo "Installed CRS $VERSION in DetectionOnly mode"
