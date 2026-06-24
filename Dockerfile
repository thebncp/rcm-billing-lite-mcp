FROM python:3.11-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY server.py .

ENV PORT=8001
ENV RCM_DB_PATH=/app/data/rcm_cache.db

RUN mkdir -p /app/data

EXPOSE 8001

CMD ["python", "server.py"]
