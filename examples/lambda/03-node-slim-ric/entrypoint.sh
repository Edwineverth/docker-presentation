#!/usr/bin/env sh
set -eu

HANDLER="${1:-index.handler}"
RIC_BIN="/var/task/node_modules/aws-lambda-ric/bin/index.mjs"

# En AWS real, Lambda setea AWS_LAMBDA_RUNTIME_API y no necesitas RIE.
if [ -n "${AWS_LAMBDA_RUNTIME_API:-}" ]; then
  exec node "$RIC_BIN" "$HANDLER"
fi

# Local: usamos RIE para poder invocar con curl/postman.
exec /usr/local/bin/aws-lambda-rie node "$RIC_BIN" "$HANDLER"
