#!/usr/bin/env bash
set -euo pipefail

# Wrapper simple de AWS CLI apuntando a LocalStack.
# Setea credenciales dummy y fuerza el endpoint local.
export AWS_ACCESS_KEY_ID="${AWS_ACCESS_KEY_ID:-test}"
export AWS_SECRET_ACCESS_KEY="${AWS_SECRET_ACCESS_KEY:-test}"
export AWS_DEFAULT_REGION="${AWS_DEFAULT_REGION:-us-east-1}"
export AWS_EC2_METADATA_DISABLED=true

exec aws --endpoint-url="http://localhost:4566" "$@"
