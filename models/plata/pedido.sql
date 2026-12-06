select
    order_id as id_pedido,
    customer_id as id_cliente,
    order_status as estado_pedido,
    cast(order_purchase_timestamp as timestamp) as fecha_compra,
    cast(order_approved_at as timestamp) as fecha_aprobacion,
    cast(order_delivered_carrier_date as timestamp) as fecha_entrega_transportista,
    cast(order_delivered_customer_date as timestamp) as fecha_entrega_cliente,
    cast(order_estimated_delivery_date as timestamp) as fecha_entrega_estimada
from read_parquet('data_bronze/olist_orders_dataset.parquet')
