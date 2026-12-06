select
    id_pedido,
    id_producto_categoria,
    id_vendedor
from {{ ref('fact_ventas') }}
group by
    id_pedido,
    id_producto_categoria,
    id_vendedor
having count(*) > 1
