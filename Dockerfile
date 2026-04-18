# Gunakan image Python resmi
FROM python:3.10-slim

# Set environment variables agar output log rapi
ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1

# Set direktori kerja di dalam container
WORKDIR /app

# Install dependencies
COPY requirements.txt /app/
RUN pip install --upgrade pip && pip install -r requirements.txt

# Copy seluruh project ke container
COPY . /app/