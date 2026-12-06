select
    geolocation_zip_code_prefix as prefijo_codigo_postal,
    geolocation_lat as latitud,
    geolocation_lng as longitud,
    geolocation_city as ciudad,
    geolocation_state as estado
from read_parquet('data_bronze/olist_geolocation_dataset.parquet')
