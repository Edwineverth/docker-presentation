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
curl -sS -X POST http://localhost:9000/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{"who":"Postman/curl"}'
```

## Troubleshooting

### `unable to unmarshal input: Expecting value: line 1 column 1 (char 0)`

Esto pasa cuando el body de la invocación **no es JSON válido** (por ejemplo, vacío).
Prueba con un JSON mínimo:

```bash
curl -sS -X POST http://localhost:9000/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{}'
```

## Handler

- Archivo: `app.py`
- Handler: `app.handler`
