#!/usr/bin/env bash
set -euo pipefail

# Invoca una Lambda en LocalStack usando el endpoint de invocaciones.
# Útil para flujos con curl/Postman.
if [[ $# -lt 2 ]]; then
  echo "usage: $0 <function_name> <json_payload>"
  echo "example: $0 demo-lambda-py-base '{\"who\":\"LocalStack\"}'"
  exit 2
fi

function_name="$1"
payload="$2"

curl -sS -X POST "http://localhost:4566/2015-03-31/functions/${function_name}/invocations" \
  -H "Content-Type: application/json" \
  -d "${payload}"
echo
