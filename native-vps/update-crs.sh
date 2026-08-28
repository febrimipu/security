#!/usr/bin/env bash
set -Eeuo pipefail
[[ ${EUID:-$(id -u)} -eq 0 ]] || { echo "Run as root" >&2; exit 1; }
VERSION="${1:?Usage: update-crs.sh VERSION VERIFIED_CRS_DIRECTORY}"
SRC="${2:?Usage: update-crs.sh VERSION VERIFIED_CRS_DIRECTORY}"
[[ -d "$SRC/rules" && -f "$SRC/crs-setup.conf.example" ]] || { echo "Invalid CRS directory" >&2; exit 1; }
DEST="/opt/owasp-crs/releases/$VERSION"
CURRENT="$(readlink -f /opt/owasp-crs/current 2>/dev/null || true)"
[[ -n "$CURRENT" ]] && printf '%s\n' "$CURRENT" > /opt/owasp-crs/.previous
rm -rf "$DEST.tmp"
cp -a "$SRC" "$DEST.tmp"
cp "$DEST.tmp/crs-setup.conf.example" "$DEST.tmp/crs-setup.conf"
rm -rf "$DEST" && mv "$DEST.tmp" "$DEST"
ln -sfn "$DEST" /opt/owasp-crs/current
if ! nginx -t; then
  [[ -n "$CURRENT" ]] && ln -sfn "$CURRENT" /opt/owasp-crs/current
  echo "Validation failed; symlink rolled back" >&2
  exit 1
fi
systemctl reload nginx
echo "CRS active: $VERSION. Keep DetectionOnly until tuning gate passes."
