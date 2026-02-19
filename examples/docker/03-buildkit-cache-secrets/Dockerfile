# syntax=docker/dockerfile:1.7

FROM node:20-alpine

WORKDIR /app

# Copiamos primero los manifests para aprovechar el cache de capas cuando el código cambia
# pero las dependencias no.
COPY package.json package-lock.json ./

# Cache de npm para acelerar builds sucesivos.
# Los cache mounts de BuildKit aceleran builds iterativos reutilizando descargas.
RUN --mount=type=cache,target=/root/.npm \
    npm ci --omit=dev

COPY index.js .

# Usamos un secreto solo en build para “probar” su disponibilidad sin hornearlo.
# - Leemos el secreto y guardamos solo un hash (prueba de uso).
# - Los secretos son efímeros: no persisten en capas de la imagen.
RUN --mount=type=secret,id=token \
    node - <<'NODE'
const crypto = require("node:crypto");
const fs = require("node:fs");

const token = fs.readFileSync("/run/secrets/token");
console.log("secret bytes length:", token.length);
console.log("secret sha256:", crypto.createHash("sha256").update(token).digest("hex"));
NODE

ENV BUILD_PROOF=ok
CMD ["node", "index.js"]
