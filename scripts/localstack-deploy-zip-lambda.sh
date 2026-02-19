#!/usr/bin/env bash
set -euo pipefail

# Despliega una Lambda ZIP en LocalStack sin depender de ECR.
#
# Uso:
#   ./scripts/localstack-deploy-zip-lambda.sh <function_name> <lambda_dir> <handler>
#
# Ejemplo:
#   ./scripts/localstack-deploy-zip-lambda.sh demo-lambda-node-zip examples/lambda/04-node-zip-localstack index.handler

if [[ $# -lt 3 ]]; then
  echo "usage: $0 <function_name> <lambda_dir> <handler>"
  echo "example: $0 demo-lambda-node-zip examples/lambda/04-node-zip-localstack index.handler"
  exit 2
fi

function_name="$1"
lambda_dir="$2"
handler="$3"

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
aws_local="$root_dir/scripts/aws-local.sh"
assume_policy="$root_dir/infra/localstack/assume-role-policy.json"

abs_lambda_dir="${root_dir}/${lambda_dir}"
zip_path="${abs_lambda_dir}/function.zip"

echo "[1/5] checking LocalStack health..."
curl -fsS "http://localhost:4566/_localstack/health" >/dev/null

echo "[2/5] ensuring IAM role exists..."
set +e
"${aws_local}" iam create-role \
  --role-name lambda-role \
  --assume-role-policy-document "file://${assume_policy}" >/dev/null 2>&1
set -e

role_arn="arn:aws:iam::000000000000:role/lambda-role"

echo "[3/5] creating ZIP (${zip_path})..."
# Para mantener esto simple y portable, creamos el ZIP con Python (sin depender de `zip`).
python3 - "$abs_lambda_dir" "$zip_path" <<'PY'
import os
import sys
import zipfile

base = sys.argv[1]
out_zip = sys.argv[2]

files = ["index.js"]
missing = [f for f in files if not os.path.exists(os.path.join(base, f))]
if missing:
    raise SystemExit(f"missing files: {missing}")

with zipfile.ZipFile(out_zip, "w", compression=zipfile.ZIP_DEFLATED) as z:
    for f in files:
        z.write(os.path.join(base, f), arcname=f)

print("wrote", out_zip)
PY

echo "[4/5] creating/updating lambda function: ${function_name}"
set +e
"${aws_local}" lambda create-function \
  --function-name "${function_name}" \
  --runtime nodejs20.x \
  --handler "${handler}" \
  --zip-file "fileb://${zip_path}" \
  --role "${role_arn}" \
  --timeout 10 \
  --memory-size 128 >/dev/null 2>&1
create_rc=$?
set -e

if [[ $create_rc -ne 0 ]]; then
  "${aws_local}" lambda update-function-code \
    --function-name "${function_name}" \
    --zip-file "fileb://${zip_path}" >/dev/null
fi

echo "[5/5] done: ${function_name}"
