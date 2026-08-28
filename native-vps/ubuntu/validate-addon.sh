#!/usr/bin/env bash
set -Eeuo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
find "$root/native-vps/ubuntu" -type f -name '*.sh' -print0 | while IFS= read -r -d '' f; do bash -n "$f"; done
[[ -f "$root/docs/UBUNTU-NATIVE.md" ]]
[[ -x "$root/native-vps/ubuntu/preflight.sh" ]]
[[ -x "$root/native-vps/ubuntu/install.sh" ]]
echo "Ubuntu addon validation passed"
