# Ejemplo 03 — BuildKit: cache mounts + secrets en build

Objetivo: enseñar 2 features de BuildKit que suben muchísimo la calidad del pipeline de imágenes:

- `--mount=type=cache`: acelera builds (pip/npm/apt, etc.)
- `--mount=type=secret`: usa secretos en build sin dejarlos en capas/imagen

## Correr

1) Crea un “secreto” local (no lo comitees):

```bash
echo -n "super-secret-token" > .secret_token
```

2) Construye usando BuildKit:

```bash
DOCKER_BUILDKIT=1 docker build \
  --secret id=token,src=.secret_token \
  -t demo/buildkit-advanced:latest .
```

3) Ejecuta:

```bash
docker run --rm demo/buildkit-advanced:latest
```

## Qué observar

- El build usa cache para pip (`/root/.cache/pip`) y acelera iteraciones.
- El secreto se lee durante el build pero **no queda** dentro de la imagen final.

