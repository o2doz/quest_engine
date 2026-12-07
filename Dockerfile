# syntax=docker/dockerfile:1
FROM python:3.13-slim

# Installe uv sans conserver son cache dans l'image finale.
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    UV_NO_CACHE=1 \
    UV_LINK_MODE=copy \
    UV_PROJECT_ENVIRONMENT=/opt/venv

# Installe les dépendances avant de copier le code afin de tirer parti du cache Docker.
COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-install-project

COPY . .

ENTRYPOINT ["uv", "run"]
CMD ["python", "app.py"]
