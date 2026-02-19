# Ejemplo 02 — Docker Compose “real” (redes, volúmenes, healthchecks)

Stack:
- `app`: API simple (Python/Flask)
- `db`: Postgres con volumen
- `nginx`: reverse proxy en red “frontend”

## Qué aprender

- `healthcheck` + `depends_on: condition: service_healthy`
- Múltiples redes (`frontend`, `backend`)
- Volúmenes para persistencia
- Variables por `env_file`

## Correr

```bash
docker compose up --build
curl http://localhost:8082/
curl http://localhost:8082/db
```

## Nota (error `no pq wrapper available`)

Si ves un error como `ImportError: no pq wrapper available`, es porque en imágenes `python:slim` suele faltar `libpq`.
En este demo se resuelve usando `psycopg[binary]` en `app/requirements.txt`.

## Limpiar

```bash
docker compose down -v
```
