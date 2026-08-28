#!/usr/bin/env bash
set -Eeuo pipefail
[[ ${EUID:-$(id -u)} -eq 0 ]] || { echo "Run as root" >&2; exit 1; }
. /etc/os-release
[[ "${ID:-}" == ubuntu ]] || { echo "Ubuntu required" >&2; exit 1; }
apt-get update
apt-get install -y --no-install-recommends software-properties-common ca-certificates curl unzip
add-apt-repository -y universe >/dev/null
apt-get update
candidate="$(apt-cache policy libnginx-mod-http-modsecurity | awk '/Candidate:/ {print $2; exit}')"
if [[ -z "$candidate" || "$candidate" == "(none)" ]]; then
  echo "ERROR: libnginx-mod-http-modsecurity is unavailable for enabled repositories." >&2
  echo "No third-party PPA will be added automatically. Use Docker or a controlled module build." >&2
  exit 2
fi
apt-get install -y nginx libmodsecurity3 libnginx-mod-http-modsecurity
module="$(dpkg -L libnginx-mod-http-modsecurity | grep '/ngx_http_modsecurity_module\.so$' | head -n1)"
[[ -n "$module" && -f "$module" ]] || { echo "Connector module file not found" >&2; exit 1; }
if ! nginx -T 2>&1 | grep -q 'ngx_http_modsecurity_module'; then
  install -d /etc/nginx/modules-enabled
  printf 'load_module %s;\n' "$module" > /etc/nginx/modules-enabled/50-mod-http-modsecurity.conf
fi
nginx -t
echo "Ubuntu ModSecurity engine and Nginx connector package installed."
