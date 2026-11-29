FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=8080 \
    ALLOWED_HOSTS="*"

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .
RUN DJANGO_SECRET_KEY="build-temp-secret-key" python manage.py collectstatic --noinput

CMD ["sh", "-c", "python -m uvicorn lms.asgi:application --host 0.0.0.0 --port ${PORT:-8080}"]