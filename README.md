# Docker (semi-avanzado) + AWS Lambda con Docker (container images)

Este repo es una “presentación ejecutable”: contiene slides en Markdown + 6 ejemplos listos para correr.

## Requisitos

- Docker Desktop (o Docker Engine + Compose v2)
- `curl`
- Opcional (para LocalStack vía AWS CLI): `aws` CLI
- Opcional: Postman
- Opcional (para exportar slides): `marp` CLI

## Estructura

- `slides/slides.md`: slides (formato Marp)
- `examples/docker/*`: 3 ejemplos Docker “semi-avanzados”
- `examples/lambda/*`: 3 ejemplos Lambda con Docker (container images)
- `infra/localstack/docker-compose.localstack.yml`: LocalStack para probar Lambdas
- `scripts/*`: helpers (deploy/invoke)

## Slides

Si usas Marp:

```bash
npx @marp-team/marp-cli@latest slides/slides.md --pdf --allow-local-files
```

## Ejemplos Docker (4)

### 1) Multi-stage + runtime liviano (Node.js)

```bash
cd examples/docker/01-multistage-node
docker build -t demo/multistage-node:latest .
docker run --rm -p 8080:8080 demo/multistage-node:latest
curl http://localhost:8080/healthz
```

### 2) Docker Compose “real” (redes, volúmenes, healthchecks, depends_on)

```bash
cd examples/docker/02-compose-stack
docker compose up --build
curl http://localhost:8082/
curl http://localhost:8082/db
```

### 3) BuildKit avanzado (cache mounts + secrets en build)

```bash
cd examples/docker/03-buildkit-cache-secrets
echo -n "super-secret-token" > .secret_token
DOCKER_BUILDKIT=1 docker build \
  --secret id=token,src=.secret_token \
  -t demo/buildkit-advanced:latest .
docker run --rm demo/buildkit-advanced:latest
```

### 4) Dockerfile por etapas con `--target` (dev → check → build → runtime)

```bash
cd examples/docker/04-stages-targets-node-ts
docker build --target typecheck -t demo/stages:typecheck .
docker build -t demo/stages:latest .
docker run --rm -p 8081:8080 demo/stages:latest
curl http://localhost:8081/healthz
```

## Ejemplos Lambda con Docker (3)

Los ejemplos usan 2 modos de prueba:

1) **Local (sin AWS/LocalStack)**: ejecutas el contenedor y llamas al endpoint del Runtime (RIE/RIC).
2) **LocalStack**: despliegas e invocas por la API compatible de AWS.

### A) Probar local (rápido) con `curl`

Python (base AWS):

```bash
cd examples/lambda/01-python-base-image
docker build -t demo/lambda-py-base:latest .
docker run --rm -p 9000:8080 demo/lambda-py-base:latest
curl -sS -X POST http://localhost:9000/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{"who":"Postman/curl"}' | jq .
```

Node (base AWS):

```bash
cd examples/lambda/02-node-base-image
docker build -t demo/lambda-node-base:latest .
docker run --rm -p 9001:8080 demo/lambda-node-base:latest
curl -sS http://localhost:9001/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{"who":"Postman/curl"}'
```

Node.js (imagen propia + `aws-lambda-ric` + RIE):

```bash
cd examples/lambda/03-node-slim-ric
docker build -t demo/lambda-node-ric:latest .
docker run --rm -p 9002:8080 demo/lambda-node-ric:latest
curl -sS -X POST http://localhost:9002/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{"who":"Postman/curl"}' | jq .
```

### B) Probar con LocalStack (deploy + invoke)

> Nota: el soporte de **Lambda container images** en LocalStack puede depender de tu versión/licencia.
> Si algo falla, igual puedes validar la lógica con el modo A (local) de arriba.
>
> Si tu LocalStack no incluye **ECR**, usa el ejemplo ZIP (Lambda 04) más abajo.

1) Levanta LocalStack:

```bash
docker compose -f infra/localstack/docker-compose.localstack.yml up -d
```

2) Despliega una Lambda (ejemplo 01) en LocalStack:

```bash
./scripts/localstack-deploy-image-lambda.sh demo-lambda-py-base examples/lambda/01-python-base-image demo/lambda-py-base:latest
```

3) Invoca por AWS CLI o por HTTP:

```bash
./scripts/localstack-invoke.sh demo-lambda-py-base '{"who":"LocalStack"}'
```

O por HTTP directo (útil en Postman):

```bash
curl -sS -X POST "http://localhost:4566/2015-03-31/functions/demo-lambda-py-base/invocations" \
  -H "Content-Type: application/json" \
  -d '{"who":"Postman"}'
```

## LocalStack (sin ECR): Lambda en ZIP (ejemplo 04)

```bash
docker compose -f infra/localstack/docker-compose.localstack.yml up -d
./scripts/localstack-deploy-zip-lambda.sh demo-lambda-node-zip examples/lambda/04-node-zip-localstack index.handler
./scripts/localstack-invoke.sh demo-lambda-node-zip '{"who":"LocalStack"}'
```

## Postman (rápido)

- **Modo local (contenedor):**
  - Method: `POST`
  - URL: `http://localhost:9000/2015-03-31/functions/function/invocations`
  - Body (raw JSON): `{"who":"Postman"}`
- **Modo LocalStack:**
  - Method: `POST`
  - URL: `http://localhost:4566/2015-03-31/functions/<NOMBRE>/invocations`
  - Body (raw JSON): `{"who":"Postman"}`
