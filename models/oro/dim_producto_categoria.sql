{{ config(alias='producto_categoria') }}

with categorias as (
    select distinct coalesce(categoria, 'sin_categoria') as categoria
    from {{ ref('producto') }}
)
select
    row_number() over (order by categoria) as id,
    categoria
from categorias
