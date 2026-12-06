from pathlib import Path

RAIZ_PROYECTO = Path(__file__).resolve().parents[1]
DIRECTORIO_CAPAS = RAIZ_PROYECTO

RUTA_CSV = RAIZ_PROYECTO / "data"
RUTA_BRONCE = DIRECTORIO_CAPAS / "data_bronze"
RUTA_PLATA = DIRECTORIO_CAPAS / "data_plata"
RUTA_ORO = DIRECTORIO_CAPAS / "data_oro"
