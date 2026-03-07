FROM python:3.12-alpine

WORKDIR /app

# Update alpine packages
RUN apk update && apk upgrade

# Upgrade pip to latest secure version
RUN pip install --no-cache-dir --upgrade pip

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app/ .

# Run container as non-root
RUN adduser -D appuser
USER appuser

EXPOSE 5000

CMD ["python", "app.py"]
