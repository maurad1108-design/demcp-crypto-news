FROM python:3.13-slim
WORKDIR /app
RUN apt-get update && apt-get install -y curl && \
    curl -LsSf https://astral.sh/uv/install.sh | sh
ENV PATH="/root/.local/bin:$PATH"
COPY . .
RUN uv venv && uv pip install -e .
CMD ["uv", "run", "rss.py"]
