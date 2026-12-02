#!/usr/bin/env bash
set -Eeuo pipefail
[[ ${EUID:-$(id -u)} -eq 0 ]] || { echo "Run as root" >&2; exit 1; }
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
native="$(cd "$here/.." && pwd)"
"$here/preflight.sh"
"$here/backup.sh"
"$here/install-engine-package.sh"
[[ -x "$native/install.sh" ]] || { echo "Missing generic installer: $native/install.sh" >&2; exit 1; }
"$native/install.sh"
echo "Ubuntu native installation finished in DetectionOnly mode."
