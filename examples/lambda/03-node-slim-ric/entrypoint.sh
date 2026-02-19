#!/usr/bin/env sh
set -eu

HANDLER="${1:-index.handler}"
RIC_BIN="/var/task/node_modules/aws-lambda-ric/bin/index.mjs"

# En AWS real, Lambda setea AWS_LAMBDA_RUNTIME_API y no necesitas RIE.
# En ese entorno, la plataforma invoca el contenedor y provee el endpoint del Runtime API.
if [ -n "${AWS_LAMBDA_RUNTIME_API:-}" ]; then
  exec node "$RIC_BIN" "$HANDLER"
fi

# Local: usamos RIE para poder invocar con curl/postman.
# RIE expone un endpoint HTTP que emula invocaciones de Lambda:
#   POST /2015-03-31/functions/function/invocations
exec /usr/local/bin/aws-lambda-rie node "$RIC_BIN" "$HANDLER"
