# Multi-stage build: PyTorch official image + uv
# Stage 1: Official PyTorch image (includes Python, PyTorch, CUDA)
FROM --platform=linux/amd64 pytorch/pytorch:2.5.1-cuda12.4-cudnn9-runtime

# Copy uv from official image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Set working directory
WORKDIR /app

# Copy project files
COPY pyproject.toml README.md ./
COPY src/ ./src/
COPY tests/ ./tests/
COPY notebooks/ ./notebooks/

# Sync dependencies
RUN uv sync --frozen

# Expose port for marimo
EXPOSE 8080

# Default command - run marimo edit server
CMD ["uv", "run", "marimo", "edit", "--host", "0.0.0.0", "--port", "8080", "notebooks/"]
