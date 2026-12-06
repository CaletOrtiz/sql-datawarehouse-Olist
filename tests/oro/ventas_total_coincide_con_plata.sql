with ventas_oro as (
    select sum(total_venta) as total
    from {{ ref('fact_ventas') }}
),
ventas_plata as (
    select sum(precio + valor_flete) as total
    from {{ ref('articulo') }}
)
select ventas_oro.total as total_oro, ventas_plata.total as total_plata
from ventas_oro
cross join ventas_plata
where abs(ventas_oro.total - ventas_plata.total) > 0.01
