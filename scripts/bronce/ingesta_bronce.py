import sys
from pathlib import Path

import polars as pl

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from rutas import RUTA_BRONCE, RUTA_CSV

if not RUTA_CSV.is_dir():
    raise FileNotFoundError(f"No existe la carpeta de archivos CSV: {RUTA_CSV}")

archivos_csv = sorted(RUTA_CSV.rglob("*.csv"))
if not archivos_csv:
    raise FileNotFoundError(f"No se encontraron archivos CSV en: {RUTA_CSV}")

RUTA_BRONCE.mkdir(parents=True, exist_ok=True)

for archivo in archivos_csv:
    salida_parquet = RUTA_BRONCE / f"{archivo.stem}.parquet"

    lf = pl.scan_csv(
        archivo,
        infer_schema_length=10000,
        ignore_errors=True,
    )
    lf.sink_parquet(salida_parquet, compression="zstd")
    print(f"Ingestado: {archivo.name} -> {salida_parquet.name}")