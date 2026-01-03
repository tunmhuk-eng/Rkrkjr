FROM python:3.8-slim

WORKDIR /app

# Installer les dépendances système + tmate
RUN apt-get update && apt-get install -y \
    curl \
    ca-certificates \
    openssh-client \
    tmate \
    && rm -rf /var/lib/apt/lists/*

# Installer JupyterLab
RUN pip install --no-cache-dir jupyterlab

ENV PORT=8080
EXPOSE 8080

# Script de démarrage
CMD sh -c "tmate -F & jupyter lab --ip=0.0.0.0 --port=${PORT} --no-browser --allow-root"
