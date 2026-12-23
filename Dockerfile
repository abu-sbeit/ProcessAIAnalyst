# Use an official slim Python runtime as a parent image
FROM python:3.12-slim

# Copy the uv and uvx binaries from the official Astral image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

WORKDIR /paia

COPY /paia/pyproject.toml /paia/uv.lock ./

RUN uv sync --frozen --no-cache --no-dev

COPY . .

CMD ["/paia/.venv/bin/fastapi", "run", "paia/main.py", "--port", "80", "--host", "0.0.0.0"]
