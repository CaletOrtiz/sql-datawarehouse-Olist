FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN pip install --no-cache-dir uv \
    && uv sync --frozen --no-dev

RUN mkdir -p .dbt data data_bronze data_oro \
    && useradd --create-home --uid 10001 app

COPY --chown=app:app data/*.csv ./data/
COPY --chown=app:app models ./models
COPY --chown=app:app tests ./tests
COPY --chown=app:app scripts/rutas.py ./scripts/rutas.py
COPY --chown=app:app scripts/bronce/ingesta_bronce.py ./scripts/bronce/ingesta_bronce.py
COPY --chown=app:app scripts/pipeline.py ./scripts/pipeline.py
COPY --chown=app:app dbt_project.yml ./
COPY --chown=app:app .dbt/profiles.yml ./.dbt/profiles.yml

RUN chown -R app:app /app

USER app

CMD ["/app/.venv/bin/python", "scripts/pipeline.py"]
