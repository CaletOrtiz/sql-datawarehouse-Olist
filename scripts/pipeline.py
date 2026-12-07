import subprocess
import sys
from pathlib import Path

import duckdb

RAIZ_PROYECTO = Path(__file__).resolve().parents[1]
RUTA_BASE_DUCKDB = RAIZ_PROYECTO / "data" / "olist.duckdb"
RUTA_PARQUET_ORO = RAIZ_PROYECTO / "data_oro"
TABLAS_ORO = (
    "tiempo",
    "producto_categoria",
    "cliente",
    "vendedor",
    "ventas",
    "calificacion",
)


def ejecutar(comando: list[str]) -> None:
    subprocess.run(comando, cwd=RAIZ_PROYECTO, check=True)


def generar_parquet_oro() -> None:
    conexion = duckdb.connect(str(RUTA_BASE_DUCKDB), read_only=True)
    try:
        tablas_disponibles = {
            fila[0]
            for fila in conexion.execute(
                """
                SELECT table_name
                FROM information_schema.tables
                WHERE table_schema = 'main_oro'
                """
            ).fetchall()
        }
        tablas_faltantes = set(TABLAS_ORO) - tablas_disponibles
        if tablas_faltantes:
            raise RuntimeError(
                f"Faltan tablas de oro en DuckDB: {sorted(tablas_faltantes)}"
            )

        RUTA_PARQUET_ORO.mkdir(parents=True, exist_ok=True)
        for tabla in TABLAS_ORO:
            ruta_salida = RUTA_PARQUET_ORO / f"{tabla}.parquet"
            ruta_sql = ruta_salida.as_posix().replace("'", "''")
            conexion.execute(
                f"COPY (SELECT * FROM main_oro.{tabla}) "
                f"TO '{ruta_sql}' (FORMAT PARQUET, COMPRESSION ZSTD)"
            )
            print(f"Exportado: main_oro.{tabla} -> {ruta_salida.name}")
    finally:
        conexion.close()


def main() -> None:
    ejecutar(
        [
            sys.executable,
            "scripts/bronce/ingesta_bronce.py",
        ]
    )
    ejecutar(
        [
            str(RAIZ_PROYECTO / ".venv" / "bin" / "dbt"),
            "build",
            "--profiles-dir",
            ".dbt",
            "--select",
            "path:models/plata",
            "path:models/oro",
        ]
    )
    generar_parquet_oro()


if __name__ == "__main__":
    main()
