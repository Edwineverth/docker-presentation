# Lambda 02 — Node.js (base image oficial de AWS)

Base: `public.ecr.aws/lambda/nodejs:20`

## Build

```bash
docker build -t demo/lambda-node-base:latest .
```

## Probar local (curl / Postman)

1) Ejecuta:

```bash
docker run --rm -p 9001:8080 demo/lambda-node-base:latest
```

2) Invoca:

```bash
curl -sS http://localhost:9001/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{"who":"Postman/curl"}'
```

## Handler

- Archivo: `index.js`
- Handler: `index.handler`

