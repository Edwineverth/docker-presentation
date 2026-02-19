---
marp: true
title: Docker (semi-avanzado) + AWS Lambda con Docker
paginate: true
---

# Docker (semi-avanzado)
## + AWS Lambda con Docker (container images)

Objetivo: salir con **patrones** y **recetas** que puedas aplicar hoy.

---

## Agenda

1) Docker “semi-avanzado”: 4 ejemplos útiles
2) Lambda con Docker: 3 formas (y trade-offs)
3) Cómo probar: local (curl/Postman) y LocalStack

---

# Parte 1 — Docker (4 ejemplos)

---

## Ejemplo 1: Multi-stage build (Node.js)

¿Por qué importa?
- Build reproducible
- Imágenes más chicas = menos CVEs, menos tiempo de pull
- Separar “toolchain” de “runtime”

Demo: `examples/docker/01-multistage-node`

---

## Ejemplo 2: Compose para stacks reales

Qué muestra:
- `healthcheck` + `depends_on: condition: service_healthy`
- Redes separadas (frontend/backend)
- Volúmenes (persistencia)

Demo: `examples/docker/02-compose-stack`

---

## Ejemplo 3: BuildKit avanzado

Qué muestra:
- `--mount=type=cache` (pip/npm/apt)
- `--mount=type=secret` (credenciales sin hornear en la imagen)

Demo: `examples/docker/03-buildkit-cache-secrets`

---

## Ejemplo 4: Dockerfile por etapas + `--target`

Qué muestra:
- Etapas “dev/check/build/runtime”
- `--target typecheck` para CI rápido
- Runtime final con deps de producción + `dist/`

Demo: `examples/docker/04-stages-targets-node-ts`

---

# Parte 2 — Lambda con Docker (3 ejemplos)

---

## Lambda con container images: mental model

- Tu imagen se ejecuta como proceso “handler”
- Lambda llama a tu runtime a través del Runtime API
- Dos caminos comunes:
  1) Imagen base oficial de AWS (más simple)
  2) Imagen propia + Runtime Interface Client (más flexible)

---

## Ejemplo A: Python (imagen base AWS)

Demo: `examples/lambda/01-python-base-image`
- Simplicidad máxima
- Buen default para la mayoría de casos

Probar local:
`POST /2015-03-31/functions/function/invocations`

---

## Ejemplo B: Node.js (imagen base AWS)

Demo: `examples/lambda/02-node-base-image`
- Similar al de Python, pero con Node 20
- Mismo endpoint de invocación local

---

## Ejemplo C: Node slim + aws-lambda-ric (+ RIE)

Demo: `examples/lambda/03-node-slim-ric`
- Control total de la base image
- Útil para “distroless-like”, hardening o toolchains específicas

---

# Parte 3 — Pruebas (Local y LocalStack)

---

## Prueba local (curl / Postman)

Cuando corres el contenedor:
- expone `8080` dentro del contenedor
- tú publicas `-p 9000:8080`

Endpoint:
`http://localhost:9000/2015-03-31/functions/function/invocations`

---

## LocalStack: deploy e invoke

Qué te da:
- API AWS-like para integrar IaC / CI
- Invocación por:
  - AWS CLI con `--endpoint-url`
  - HTTP directo (Postman)

Repo:
- `infra/localstack/docker-compose.localstack.yml`
- `scripts/localstack-*.sh`

---

## Cierre

Checklist para producción:
- Multi-stage + base mínima
- No hornear secretos (BuildKit secrets / runtime secrets)
- Healthchecks reales
- Lambda images: handler correcto + tamaño bajo control
