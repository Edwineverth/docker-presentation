# syntax=docker/dockerfile:1.7

FROM node:20-bookworm AS deps

WORKDIR /var/task

# aws-lambda-ric compila un binario nativo: necesita toolchain (cmake, g++, make, python3).
RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    ca-certificates \
    cmake \
    g++ \
    make \
    python3 \
  && rm -rf /var/lib/apt/lists/*

COPY package.json package-lock.json ./
# Cache de npm con BuildKit para acelerar builds iterativos.
RUN --mount=type=cache,target=/root/.npm \
    npm ci --omit=dev

FROM node:20-bookworm-slim AS runtime

WORKDIR /var/task

# RIE para invocación local por HTTP (curl/Postman)
ADD https://github.com/aws/aws-lambda-runtime-interface-emulator/releases/latest/download/aws-lambda-rie /usr/local/bin/aws-lambda-rie
RUN chmod +x /usr/local/bin/aws-lambda-rie

# Copia el módulo nativo compilado + dependencias desde la etapa `deps`.
COPY --from=deps /var/task/node_modules ./node_modules
COPY index.js ./index.js
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8080
ENTRYPOINT ["/entrypoint.sh"]
CMD ["index.handler"]
