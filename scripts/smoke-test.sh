#!/usr/bin/env bash
set -Eeuo pipefail
BASE="${1:?Usage: smoke-test.sh BASE_URL}"
BASE="${BASE%/}"
echo "[1/3] Normal request"
curl -fsS -o /dev/null -w 'status=%{http_code}\n' "$BASE/"
echo "[2/3] SQLi-shaped request (DetectionOnly may return backend status; On should return 403)"
curl -sS -o /dev/null -w 'status=%{http_code}\n' "$BASE/?id=1%20UNION%20SELECT%201,2,3" || true
echo "[3/3] XSS-shaped request"
curl -sS -o /dev/null -w 'status=%{http_code}\n' "$BASE/?q=%3Cscript%3Ealert(1)%3C%2Fscript%3E" || true
echo "Inspect the ModSecurity audit log and verify matching rule IDs."
