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
Los modelos de plata usan nombres de tabla singulares en español y traducen
los nombres de las columnas. La tabla `resena` conserva solo la puntuación,
el pedido y las fechas de creación y respuesta.
La capa oro se materializa como tablas en el esquema `main_oro`: incluye las
dimensiones `tiempo`, `producto_categoria`, `cliente` y `vendedor`, y los hechos
`ventas` (un registro por pedido, categoría y vendedor, con precio y flete
agregados) y `calificacion` (un registro por reseña). El número de línea del
artículo no se interpreta como identificador de producto ni como cantidad. El
ticket medio queda fuera de dbt para calcularse en consultas o reportes.

## Notebook

Selecciona el entorno `.venv` como kernel de Python en Jupyter o VS Code. El
entorno incluye `ipykernel`, DuckDB y Polars.

## Rutas de los scripts de ingesta

Las rutas compartidas por los scripts están definidas en `scripts/rutas.py`.
Los CSV de entrada se leen desde `data/` en el repositorio; las capas se guardan
en `data_bronze/`, `data_plata/` y `data_oro/` dentro del repositorio. Los
scripts de cada etapa deben importar de ese módulo las rutas de entrada y salida
que necesiten.

## Publicar Parquet en GitHub Releases

El `Dockerfile` ejecuta la ingesta, construye las capas plata y oro con dbt, y
exporta las seis tablas de oro a `data_oro/` como Parquet. Al publicar un GitHub
Release, el workflow `.github/workflows/generar-parquet.yml` construye la imagen
y adjunta esos seis Parquet directamente al Release. Para repetirlo en un
Release existente, ejecútalo manualmente desde Actions seleccionando la rama
`main` en "Use workflow from" e indicando la etiqueta exacta del Release (por
ejemplo, `v1.0.0`). Así se usa el pipeline actual, aunque el Release apunte a un
commit anterior.

Para probar el contenedor localmente:

```bash
docker build -t olist-oro .
mkdir -p data_oro
chmod a+rwx data_oro
docker run --rm \
  --mount "type=bind,source=$PWD/data_oro,target=/app/data_oro" \
  olist-oro
```
