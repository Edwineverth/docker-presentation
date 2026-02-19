import os
import time

from flask import Flask, jsonify
import psycopg


# Servicio Flask usado por el ejemplo de Docker Compose.
# Demuestra:
# - comunicación entre servicios (app -> db) por DNS interno de Docker
# - endpoint de salud usado por `healthcheck`
# - reverse proxy mediante NGINX
app = Flask(__name__)


@app.get("/")
def index():
    # Respuesta JSON simple para validar routing y conectividad (host -> nginx -> app).
    return jsonify(
        message="hola desde Flask detrás de NGINX (Compose)",
        timestamp=time.time(),
    )


@app.get("/healthz")
def healthz():
    # Healthcheck mínimo usado por Docker Compose.
    return "ok"


@app.get("/db")
def db():
    # Demuestra conectividad a Postgres y una query simple.
    database_url = os.environ["DATABASE_URL"]
    with psycopg.connect(database_url) as conn:
        with conn.cursor() as cur:
            cur.execute("select now()")
            row = cur.fetchone()
    return jsonify(db_time=str(row[0]))


def main():
    # Bind en 0.0.0.0 para que NGINX (otro contenedor) pueda alcanzar este servicio.
    port = int(os.environ.get("APP_PORT", "8000"))
    app.run(host="0.0.0.0", port=port)


if __name__ == "__main__":
    main()
