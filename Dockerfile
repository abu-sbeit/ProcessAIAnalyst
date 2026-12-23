FROM python:3.12-slim AS builder
COPY --from=ghcr.io/astral-sh/uv:latest /uv /bin/
WORKDIR /app
COPY paia/pyproject.toml paia/uv.lock ./
RUN uv sync --frozen --no-cache --no-dev
COPY paia/ .

FROM python:3.12-slim
WORKDIR /app
COPY --from=builder /app /app
CMD ["/app/.venv/bin/fastapi", "run", "main.py", "--host", "0.0.0.0", "--port", "80"]