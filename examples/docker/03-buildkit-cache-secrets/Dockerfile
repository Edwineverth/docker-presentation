# syntax=docker/dockerfile:1.7

FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .

# Cache de pip para acelerar builds sucesivos.
RUN --mount=type=cache,target=/root/.cache/pip \
    pip install --no-cache-dir -r requirements.txt

COPY main.py .

# Usamos un secreto solo en build para “probar” su disponibilidad sin hornearlo.
# - Leemos el secreto y guardamos solo un hash (prueba de uso).
RUN --mount=type=secret,id=token \
    python - <<'PY'
import hashlib
from pathlib import Path

token = Path("/run/secrets/token").read_bytes()
print("secret bytes length:", len(token))
print("secret sha256:", hashlib.sha256(token).hexdigest())
PY

ENV BUILD_PROOF=ok
CMD ["python", "main.py"]
