FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PORT=8080

WORKDIR /app

COPY . .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .
RUN SECRET_KEY=build-temp-key python manage.py collectstatic --noinput

CMD ["sh", "-c", "python -m uvicorn lms.asgi:application --host 0.0.0.0 --port ${PORT:-8080}"]