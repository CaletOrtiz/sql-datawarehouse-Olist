select
    order_id as id_pedido,
    order_item_id as numero_articulo,
    product_id as id_producto,
    seller_id as id_vendedor,
    cast(shipping_limit_date as timestamp) as fecha_limite_envio,
    price as precio,
    freight_value as valor_flete
from read_parquet('data_bronze/olist_order_items_dataset.parquet')
