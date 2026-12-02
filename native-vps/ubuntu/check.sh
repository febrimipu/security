#!/usr/bin/env bash
set -Eeuo pipefail
. /etc/os-release
[[ "${ID:-}" == ubuntu ]]
dpkg-query -W libnginx-mod-http-modsecurity libmodsecurity3 >/dev/null
nginx -t
nginx -T 2>&1 | grep -q 'ngx_http_modsecurity_module'
[[ -L /opt/owasp-crs/current ]]
[[ -f /etc/nginx/modsec/main.conf ]]
grep -Eq '^SecRuleEngine[[:space:]]+(DetectionOnly|On)$' /etc/modsecurity.d/local/modsecurity-override.conf
echo "Ubuntu native WAF checks passed"
