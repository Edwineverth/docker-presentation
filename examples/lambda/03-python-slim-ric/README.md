# Lambda 03 — Python slim + Runtime Interface Client (RIC)

Este ejemplo muestra cómo armar una imagen **propia** (no base de AWS) y agregar el Runtime Interface Client:

- Paquete: `awslambdaric`
- Entry point: `python -m awslambdaric app.handler`

Útil cuando:
- quieres una base image distinta
- necesitas hardening/scan o control de dependencias del OS

## Build

```bash
docker build -t demo/lambda-py-ric:latest .
```

## Probar local (curl / Postman)

1) Ejecuta:

```bash
docker run --rm -p 9002:8080 demo/lambda-py-ric:latest
```

2) Invoca:

```bash
curl -sS http://localhost:9002/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{"who":"Postman/curl"}'
```

## Handler

- Archivo: `app.py`
- Handler: `app.handler`

