# Ejemplo 01 — Multi-stage build (Node.js)

Objetivo: mostrar un build multi-stage típico en Node:

- Stage `deps`: instala dependencias (cacheable)
- Stage `runtime`: copia solo lo necesario para correr

## Correr

```bash
docker build -t demo/multistage-node:latest .
docker run --rm -p 8080:8080 demo/multistage-node:latest
curl http://localhost:8080/
curl http://localhost:8080/healthz
```

## Puntos clave

- `npm ci` + `package-lock.json` = builds reproducibles.
- Se copia `node_modules` desde el stage de deps y el código mínimo (`server.js`).
- El contenedor corre como `USER node`.

