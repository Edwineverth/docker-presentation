# syntax=docker/dockerfile:1.7

FROM node:20-alpine AS base
WORKDIR /app

# --- Dev deps (para typecheck/build) ---
FROM base AS deps-dev
COPY package.json package-lock.json ./
# Instala dev dependencies (TypeScript, @types/*) para etapas de check/build.
RUN --mount=type=cache,target=/root/.npm \
    npm ci

FROM deps-dev AS typecheck
COPY tsconfig.json ./
COPY src ./src
# Target útil en CI para fallar rápido sin construir la imagen final.
RUN npm run typecheck

FROM deps-dev AS build
COPY tsconfig.json ./
COPY src ./src
# Genera `dist/` (JS compilado) que se usa en la etapa runtime.
RUN npm run build

# --- Prod deps (solo runtime) ---
FROM base AS deps-prod
ENV NODE_ENV=production
COPY package.json package-lock.json ./
# Instala solo dependencias de producción para achicar la imagen final.
RUN --mount=type=cache,target=/root/.npm \
    npm ci --omit=dev

FROM base AS runtime
ENV NODE_ENV=production
COPY --from=deps-prod /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist
EXPOSE 8080
USER node
CMD ["node", "dist/index.js"]
