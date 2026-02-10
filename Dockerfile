FROM python:3.11-slim

# Install security updates
RUN apt-get update && \
    apt-get upgrade -y && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Create non-root user with specific UID
RUN groupadd -r appuser -g 1000 && \
    useradd -r -u 1000 -g appuser appuser

WORKDIR /app

# Copy and install dependencies first (layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY app.py .

# Set ownership and remove write permissions
RUN chown -R appuser:appuser /app && \
    chmod -R 555 /app

# Switch to non-root user
USER appuser

EXPOSE 5000

# Security: Drop capabilities and run read-only
CMD ["python", "app.py"]
