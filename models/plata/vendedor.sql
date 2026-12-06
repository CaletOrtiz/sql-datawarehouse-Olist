select
    seller_id as id_vendedor,
    seller_zip_code_prefix as prefijo_codigo_postal,
    seller_city as ciudad,
    seller_state as estado
from read_parquet('data_bronze/olist_sellers_dataset.parquet')
