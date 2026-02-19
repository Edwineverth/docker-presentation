# Ejemplo 04 — Dockerfile por etapas “dev → check → build → runtime” (Node + TypeScript)

Este ejemplo no es “multi-stage por performance” solamente: es multi-stage para **controlar responsabilidades**.

## Qué muestra

- Etapas con nombres (`deps-dev`, `typecheck`, `build`, `deps-prod`, `runtime`)
- Targets (`--target`) para correr checks en CI sin construir la imagen final
- Dev deps (TypeScript / types) solo en etapas de build/check
- Runtime final con solo deps de producción + `dist/`

## Comandos útiles

### 1) Solo typecheck (rápido para CI)

```bash
docker build --target typecheck -t demo/stages:typecheck .
```

### 2) Construir la imagen final

```bash
docker build -t demo/stages:latest .
```

### 3) Ejecutar

```bash
docker run --rm -p 8081:8080 demo/stages:latest
curl http://localhost:8081/healthz
```

## Nota

Este ejemplo incluye `package-lock.json` y usa `npm ci` para builds reproducibles.
