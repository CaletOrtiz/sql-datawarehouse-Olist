select
    review_score as puntuacion,
    order_id as id_pedido,
    cast(review_creation_date as timestamp) as fecha_creacion,
    cast(review_answer_timestamp as timestamp) as fecha_respuesta
from read_parquet('data_bronze/olist_order_reviews_dataset.parquet')
