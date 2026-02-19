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
curl http://localhost:8080/
curl http://localhost:8080/db
```

## Limpiar

```bash
docker compose down -v
```

