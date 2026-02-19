#!/usr/bin/env bash
set -euo pipefail

# Despliega una Lambda (container image) en LocalStack:
# - build de la imagen local
# - creación de repo ECR en LocalStack
# - tag/push hacia ECR LocalStack
# - create (o update) de la Lambda apuntando a esa ImageUri
if [[ $# -lt 3 ]]; then
  echo "usage: $0 <function_name> <lambda_dir> <local_image_tag>"
  echo "example: $0 demo-lambda-py-base examples/lambda/01-python-base-image demo/lambda-py-base:latest"
  exit 2
fi

function_name="$1"
lambda_dir="$2"
local_image_tag="$3"

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
aws_local="$root_dir/scripts/aws-local.sh"
assume_policy="$root_dir/infra/localstack/assume-role-policy.json"

echo "[1/6] checking LocalStack health..."
curl -fsS "http://localhost:4566/_localstack/health" >/dev/null

echo "[2/6] building image: ${local_image_tag} (context=${lambda_dir})"
docker build -t "${local_image_tag}" "${root_dir}/${lambda_dir}"

echo "[3/6] ensuring IAM role exists..."
set +e
"${aws_local}" iam create-role \
  --role-name lambda-role \
  --assume-role-policy-document "file://${assume_policy}" >/dev/null 2>&1
set -e

role_arn="arn:aws:iam::000000000000:role/lambda-role"

echo "[4/6] ensuring ECR repository exists..."
set +e
"${aws_local}" ecr create-repository --repository-name "${function_name}" >/dev/null 2>&1
set -e

repo_json="$("${aws_local}" ecr describe-repositories --repository-names "${function_name}")"
repo_uri="$(python3 - <<'PY'
import json,sys
data=json.load(sys.stdin)
print(data["repositories"][0]["repositoryUri"])
PY
<<<"$repo_json")"

image_uri="${repo_uri}:latest"

echo "[5/6] pushing image to LocalStack ECR: ${image_uri}"
docker tag "${local_image_tag}" "${image_uri}"
docker push "${image_uri}"

echo "[6/6] creating/updating lambda function: ${function_name}"
set +e
"${aws_local}" lambda create-function \
  --function-name "${function_name}" \
  --package-type Image \
  --code "ImageUri=${image_uri}" \
  --role "${role_arn}" \
  --timeout 10 \
  --memory-size 128 >/dev/null 2>&1
create_rc=$?
set -e

if [[ $create_rc -ne 0 ]]; then
  "${aws_local}" lambda update-function-code \
    --function-name "${function_name}" \
    --image-uri "${image_uri}" >/dev/null
fi

echo "done: ${function_name}"
