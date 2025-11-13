# Python 3.13 ARM-based image
FROM --platform=linux/arm64 python:3.13-slim
# set work directory
WORKDIR /src

# set environment variables
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Install uv package manager
RUN pip install --no-cache-dir uv

# Copy application files
COPY . /src/

# Install dependencies (Auto-detects pyproject.toml or requirements.txt)
RUN uv pip install --system -r requirements.txt

# Set the correct Python path
ENV PYTHONPATH=/src


# Expose correct port
EXPOSE 8000

# Correct start command
ENTRYPOINT ["uv", "run", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]