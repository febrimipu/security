#!/usr/bin/env bash
set -Eeuo pipefail
fail=0
say(){ printf '%-34s %s\n' "$1" "$2"; }
[[ -r /etc/os-release ]] || { echo "ERROR: /etc/os-release missing" >&2; exit 1; }
. /etc/os-release
[[ "${ID:-}" == ubuntu ]] || { echo "ERROR: Ubuntu required; found ${ID:-unknown}" >&2; exit 1; }
case "${VERSION_ID:-}" in
  22.04) support="supported with limited native-package availability" ;;
  24.04) support="supported" ;;
  26.04) support="experimental until runtime-tested" ;;
  *) echo "ERROR: supported Ubuntu versions: 22.04, 24.04, 26.04" >&2; exit 1 ;;
esac
say "Ubuntu" "$VERSION_ID ($support)"
say "Architecture" "$(dpkg --print-architecture 2>/dev/null || uname -m)"
say "Kernel" "$(uname -r)"
for c in apt-get apt-cache dpkg systemctl curl unzip; do
  if command -v "$c" >/dev/null; then say "$c" "OK"; else say "$c" "MISSING"; fail=1; fi
done
if command -v nginx >/dev/null; then
  say "Nginx" "$(nginx -v 2>&1)"
  if dpkg-query -W nginx >/dev/null 2>&1; then say "Nginx origin" "Ubuntu/Debian package"; else say "Nginx origin" "non-dpkg; package module may be ABI-incompatible"; fi
else
  say "Nginx" "not installed"
fi
candidate="$(apt-cache policy libnginx-mod-http-modsecurity 2>/dev/null | awk '/Candidate:/ {print $2; exit}')"
if [[ -n "$candidate" && "$candidate" != "(none)" ]]; then
  say "ModSecurity connector package" "$candidate"
else
  say "ModSecurity connector package" "unavailable; native installer will stop safely"
fi
mem_kb="$(awk '/MemTotal:/ {print $2}' /proc/meminfo 2>/dev/null || echo 0)"
(( mem_kb >= 1000000 )) || say "Memory warning" "less than 1 GB detected"
disk_kb="$(df -Pk / | awk 'NR==2 {print $4}')"
(( disk_kb >= 1048576 )) || say "Disk warning" "less than 1 GB free"
(( fail == 0 )) || exit 1
echo "Preflight completed; no system changes were made."
