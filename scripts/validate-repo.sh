#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
find "$ROOT" -type f -name '*.sh' -print0 | while IFS= read -r -d '' f; do bash -n "$f"; done
if [[ -d "$ROOT/vendor/coreruleset-$(cat "$ROOT/VERSION")" ]]; then
  [[ -f "$ROOT/vendor/coreruleset-$(cat "$ROOT/VERSION")/crs-setup.conf.example" ]]
  [[ -d "$ROOT/vendor/coreruleset-$(cat "$ROOT/VERSION")/rules" ]]
else
  echo "NOTICE: vendored CRS absent; run scripts/fetch-crs.sh before native installation"
fi
if command -v docker >/dev/null 2>&1; then
  (cd "$ROOT/docker" && cp -n .env.example .env.test && docker compose --env-file .env.test -f compose.yml config >/dev/null && rm -f .env.test)
fi
echo "Repository validation passed"
