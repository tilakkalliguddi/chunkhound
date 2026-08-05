FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && \
    apt-get install -y curl git build-essential && \
    rm -rf /var/lib/apt/lists/*

RUN curl -LsSf https://astral.sh/uv/install.sh | sh

ENV PATH="/root/.local/bin:${PATH}"

COPY . .

RUN uv sync

RUN uv build

EXPOSE 8000

CMD ["uv", "run", "chunkhound", "--help"]
