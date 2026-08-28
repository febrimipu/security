#!/usr/bin/env bash
set -Eeuo pipefail
nginx -t
[[ -L /opt/owasp-crs/current ]]
[[ -f /opt/owasp-crs/current/crs-setup.conf ]]
[[ -f /etc/nginx/modsec/main.conf ]]
grep -Eq '^SecRuleEngine[[:space:]]+(DetectionOnly|On)$' /etc/modsecurity.d/local/modsecurity-override.conf
echo "Native WAF configuration checks passed"
