FROM ghcr.io/mlflow/mlflow:latest
COPY --from=ghcr.io/astral-sh/uv:0.13.17 /uv /usr/local/bin/uv

# The upstream MLflow image does not include a PostgreSQL driver. Both the
# schema bootstrap in start.sh and MLflow's SQLAlchemy backend store need it.
RUN uv pip install --python "$(command -v python)" --no-cache psycopg2-binary==2.9.10
