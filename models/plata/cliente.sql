select
    customer_id as id_cliente,
    customer_unique_id as id_cliente_unico,
    customer_zip_code_prefix as prefijo_codigo_postal,
    customer_city as ciudad,
    customer_state as estado
from read_parquet('data_bronze/olist_customers_dataset.parquet')
