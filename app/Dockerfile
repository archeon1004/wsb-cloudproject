FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
RUN apt-get update && apt-get upgrade \
    && apt-get install -y --no-install-recommends curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*
RUN pip install --no-cache-dir --upgrade pip
COPY server.py .
# Document the application port
EXPOSE 8000
# Start the API
CMD ["uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8000","--no-server-header"]
HEALTHCHECK --interval=360s --timeout=10s --start-period=5s --retries=3 CMD [ "$(curl -s -o /dev/null -w '%{http_code}' --max-time 4 http://localhost:8000/HealthStatus)" = "200" ] || exit 1