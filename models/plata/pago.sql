select
    order_id as id_pedido,
    payment_sequential as numero_pago,
    payment_type as tipo_pago,
    payment_installments as cuotas,
    payment_value as valor_pago
from read_parquet('data_bronze/olist_order_payments_dataset.parquet')
