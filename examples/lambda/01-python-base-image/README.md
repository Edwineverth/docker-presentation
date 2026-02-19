# Lambda 01 — Python (base image oficial de AWS)

Base: `public.ecr.aws/lambda/python:3.12`

## Build

```bash
docker build -t demo/lambda-py-base:latest .
```

## Probar local (curl / Postman)

1) Ejecuta el contenedor:

```bash
docker run --rm -p 9000:8080 demo/lambda-py-base:latest
```

2) Invoca:

```bash
curl -sS http://localhost:9000/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{"who":"Postman/curl"}'
```

## Handler

- Archivo: `app.py`
- Handler: `app.handler`

