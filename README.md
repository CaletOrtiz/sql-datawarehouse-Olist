# Olist Data Warehouse

Entorno de análisis y transformación con Python, DuckDB, Polars y dbt.

## Preparar el entorno

Requiere Python 3.10 o posterior y [uv](https://docs.astral.sh/uv/).

```bash
uv sync
```

Para activar el entorno en la terminal:

```bash
source .venv/bin/activate
```

## dbt

El perfil local está en `.dbt/profiles.yml` y guarda la base DuckDB en
`data/olist.duckdb`. Ejecuta los comandos de dbt desde la raíz del proyecto:

```bash
uv run dbt debug --profiles-dir .dbt
uv run dbt run --profiles-dir .dbt
```

Los modelos se organizan en `models/bronce`, `models/plata` y `models/oro`.
Bronce y plata se materializan como vistas; oro, como tablas.

## Notebook

Selecciona el entorno `.venv` como kernel de Python en Jupyter o VS Code. El
entorno incluye `ipykernel`, DuckDB y Polars.
