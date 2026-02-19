# Lambda 03 — Node.js slim + Runtime Interface Client (RIC)

Este ejemplo muestra cómo armar una imagen **propia** (no base image de AWS) y agregar el Runtime Interface Client:

- Paquete npm: `aws-lambda-ric`
- Wrapper `entrypoint.sh`:
  - Si detecta `AWS_LAMBDA_RUNTIME_API` (AWS real), corre RIC directo
  - Si **no** lo detecta (local), usa **RIE** + RIC para poder invocar con `curl`/Postman

Útil cuando:
- quieres una base image distinta
- necesitas hardening/scan o control de dependencias del OS

## Build

```bash
docker build -t demo/lambda-node-ric:latest .
```

## Nota (build tools)

`aws-lambda-ric` compila un binario nativo, así que en el Dockerfile hay un stage `deps` que instala `cmake/g++/make/python3`
y luego copia `node_modules` a un runtime `slim` para no llevarse todo el toolchain.

## Probar local (curl / Postman)

1) Ejecuta:

```bash
docker run --rm -p 9002:8080 demo/lambda-node-ric:latest
```

2) Invoca:

```bash
curl -sS -X POST http://localhost:9002/2015-03-31/functions/function/invocations \
  -H 'Content-Type: application/json' \
  -d '{"who":"Postman/curl"}'
```

## Handler

- Archivo: `index.js`
- Handler: `index.handler`

## Nota (path del RIC)

En `aws-lambda-ric` el ejecutable es `bin/index.mjs` (no `index.js`), por eso el entrypoint lo invoca así.
