select
    product_id as id_producto,
    product_category_name as categoria,
    product_name_lenght as longitud_nombre,
    product_description_lenght as longitud_descripcion,
    product_photos_qty as cantidad_fotos,
    product_weight_g as peso_gramos,
    product_length_cm as longitud_cm,
    product_height_cm as altura_cm,
    product_width_cm as ancho_cm
from read_parquet('data_bronze/olist_products_dataset.parquet')
