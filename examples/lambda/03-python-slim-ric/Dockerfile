# syntax=docker/dockerfile:1

FROM python:3.12-slim

WORKDIR /var/task

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

# Lambda Runtime API escucha en 8080.
EXPOSE 8080

ENTRYPOINT ["python", "-m", "awslambdaric"]
CMD ["app.handler"]

