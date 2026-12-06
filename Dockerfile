FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN pip install --no-cache-dir polars==2.2.0 \
    && useradd --create-home --uid 10001 app \
    && mkdir -p /app/data_bronze \
    && chown app:app /app/data_bronze

COPY --chown=app:app data/*.csv /app/data/
COPY --chown=app:app scripts/rutas.py /app/scripts/rutas.py
COPY --chown=app:app scripts/bronce/ingesta_bronce.py /app/scripts/bronce/ingesta_bronce.py

USER app

CMD ["python", "scripts/bronce/ingesta_bronce.py"]
