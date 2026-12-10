# Базовый образ тот же, что в практической работе № 7
FROM python:3.12-slim

RUN useradd --system --no-create-home app

WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY app.py .

USER app
EXPOSE 5001
CMD ["gunicorn", "--bind", "0.0.0.0:5001", "--access-logfile", "-", "app:app"]
