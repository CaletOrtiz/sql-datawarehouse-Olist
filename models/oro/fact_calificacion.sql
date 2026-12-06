{{ config(alias='calificacion') }}

with resenas as (
    select
        resena.id_pedido,
        pedido.id_cliente,
        resena.puntuacion,
        resena.fecha_creacion,
        resena.fecha_respuesta,
        date_diff(
            'day',
            cast(resena.fecha_creacion as date),
            cast(resena.fecha_respuesta as date)
        ) as dias_respuesta
    from {{ ref('resena') }} as resena
    inner join {{ ref('pedido') }} as pedido
        on resena.id_pedido = pedido.id_pedido
)
select
    row_number() over (
        order by resenas.id_pedido, resenas.fecha_creacion, resenas.fecha_respuesta
    ) as id_calificacion,
    tiempo.id as id_tiempo,
    cliente.id as id_cliente,
    resenas.id_pedido,
    resenas.puntuacion,
    resenas.dias_respuesta
from resenas
inner join {{ ref('dim_tiempo') }} as tiempo
    on tiempo.fecha = cast(resenas.fecha_creacion as date)
inner join {{ ref('dim_cliente') }} as cliente
    on cliente.id_cliente = resenas.id_cliente
