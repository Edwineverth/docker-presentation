# syntax=docker/dockerfile:1.7

FROM node:20-alpine AS base
WORKDIR /app

# --- Dev deps (para typecheck/build) ---
FROM base AS deps-dev
COPY package.json package-lock.json ./
RUN --mount=type=cache,target=/root/.npm \
    npm ci

FROM deps-dev AS typecheck
COPY tsconfig.json ./
COPY src ./src
RUN npm run typecheck

FROM deps-dev AS build
COPY tsconfig.json ./
COPY src ./src
RUN npm run build

# --- Prod deps (solo runtime) ---
FROM base AS deps-prod
ENV NODE_ENV=production
COPY package.json package-lock.json ./
RUN --mount=type=cache,target=/root/.npm \
    npm ci --omit=dev

FROM base AS runtime
ENV NODE_ENV=production
COPY --from=deps-prod /app/node_modules ./node_modules
COPY --from=build /app/dist ./dist
EXPOSE 8080
USER node
CMD ["node", "dist/index.js"]
