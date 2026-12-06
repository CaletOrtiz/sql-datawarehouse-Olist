{{ config(alias='ventas') }}

with lineas_venta as (
    select
        articulo.id_pedido,
        articulo.numero_articulo,
        pedido.id_cliente,
        articulo.id_vendedor,
        coalesce(producto.categoria, 'sin_categoria') as categoria,
        pedido.fecha_compra,
        pedido.fecha_entrega_transportista,
        pedido.fecha_entrega_cliente,
        articulo.precio,
        articulo.valor_flete
    from {{ ref('articulo') }} as articulo
    inner join {{ ref('pedido') }} as pedido
        on articulo.id_pedido = pedido.id_pedido
    inner join {{ ref('producto') }} as producto
        on articulo.id_producto = producto.id_producto
)
select
    row_number() over (
        order by linea.id_pedido, linea.numero_articulo
    ) as id_venta,
    linea.id_pedido,
    linea.numero_articulo,
    tiempo.id as id_tiempo,
    categoria.id as id_producto_categoria,
    cliente.id as id_cliente,
    vendedor.id as id_vendedor,
    linea.precio as precio_total,
    linea.valor_flete as transporte_costo_total,
    linea.precio + linea.valor_flete as total_venta,
    date_diff(
        'day',
        cast(linea.fecha_compra as date),
        cast(linea.fecha_entrega_transportista as date)
    ) as dias_envio,
    date_diff(
        'day',
        cast(linea.fecha_compra as date),
        cast(linea.fecha_entrega_cliente as date)
    ) as dias_entrega
from lineas_venta as linea
inner join {{ ref('dim_tiempo') }} as tiempo
    on tiempo.fecha = cast(linea.fecha_compra as date)
inner join {{ ref('dim_producto_categoria') }} as categoria
    on categoria.categoria = linea.categoria
inner join {{ ref('dim_cliente') }} as cliente
    on cliente.id_cliente = linea.id_cliente
inner join {{ ref('dim_vendedor') }} as vendedor
    on vendedor.id_vendedor = linea.id_vendedor
