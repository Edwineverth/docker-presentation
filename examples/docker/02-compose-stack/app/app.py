import os
import time

from flask import Flask, jsonify
import psycopg


app = Flask(__name__)


@app.get("/")
def index():
    return jsonify(
        message="hola desde Flask detrás de NGINX (Compose)",
        timestamp=time.time(),
    )


@app.get("/healthz")
def healthz():
    return "ok"


@app.get("/db")
def db():
    database_url = os.environ["DATABASE_URL"]
    with psycopg.connect(database_url) as conn:
        with conn.cursor() as cur:
            cur.execute("select now()")
            row = cur.fetchone()
    return jsonify(db_time=str(row[0]))


def main():
    port = int(os.environ.get("APP_PORT", "8000"))
    app.run(host="0.0.0.0", port=port)


if __name__ == "__main__":
    main()

