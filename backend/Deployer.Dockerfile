FROM python:3.11-slim
COPY --from=ghcr.io/astral-sh/uv:0.13.17 /uv /usr/local/bin/uv

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_EXCLUDE=/app/backend/uv-excludes.txt

WORKDIR /app

COPY backend/requirements.txt /tmp/backend-requirements.txt
COPY backend/deployer-requirements.txt /tmp/deployer-requirements.txt
COPY backend/uv-excludes.txt /app/backend/uv-excludes.txt
RUN uv pip install --system --no-cache -r /tmp/backend-requirements.txt -r /tmp/deployer-requirements.txt

COPY backend /app/backend

CMD ["python", "backend/deployer.py"]
