# Lambda 04 — Node.js en ZIP (compatible con LocalStack free)

Este ejemplo existe para el caso real que te pasó: **LocalStack free no incluye ECR**, y por eso no puedes desplegar Lambdas como *container image*.

Aquí usamos el modo clásico:
- Código en ZIP
- `lambda create-function --runtime nodejs20.x --handler index.handler --zip-file ...`

## Deploy a LocalStack

1) Levanta LocalStack:

```bash
docker compose -f infra/localstack/docker-compose.localstack.yml up -d
```

2) Despliega la Lambda (ZIP):

```bash
./scripts/localstack-deploy-zip-lambda.sh demo-lambda-node-zip examples/lambda/04-node-zip-localstack index.handler
```

## Invocar (curl / Postman)

### curl

```bash
curl -sS -X POST "http://localhost:4566/2015-03-31/functions/demo-lambda-node-zip/invocations" \
  -H "Content-Type: application/json" \
  -d '{"who":"Postman"}'
echo
```

### Postman

- Method: `POST`
- URL: `http://localhost:4566/2015-03-31/functions/demo-lambda-node-zip/invocations`
- Body: raw JSON
  - `{"who":"Postman"}`

