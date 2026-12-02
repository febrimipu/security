#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="${1:-$(tr -d '[:space:]' < "$ROOT/VERSION")}"
BASE="https://github.com/coreruleset/coreruleset/releases/download/v${VERSION}"
ARCHIVE="coreruleset-${VERSION}-minimal.zip"
DEST="$ROOT/vendor/coreruleset-${VERSION}"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
command -v curl >/dev/null
command -v unzip >/dev/null
curl --fail --location --proto '=https' --tlsv1.2 --output "$TMP/$ARCHIVE" "$BASE/$ARCHIVE"
if [[ -n "${CRS_SHA256:-}" ]]; then
  printf '%s  %s\n' "$CRS_SHA256" "$TMP/$ARCHIVE" | sha256sum -c -
else
  echo "WARNING: CRS_SHA256 is unset. Verify the signed release before production." >&2
fi
unzip -q "$TMP/$ARCHIVE" -d "$TMP/out"
SRC="$(find "$TMP/out" -mindepth 1 -maxdepth 1 -type d | head -n1)"
[[ -n "$SRC" && -d "$SRC/rules" && -f "$SRC/crs-setup.conf.example" ]]
mkdir -p "$ROOT/vendor"
rm -rf "$DEST"
cp -a "$SRC" "$DEST"
echo "Fetched OWASP CRS $VERSION into $DEST"
