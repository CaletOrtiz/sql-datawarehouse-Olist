{{ config(alias='cliente') }}

select
    row_number() over (order by id_cliente) as id,
    id_cliente,
    ciudad,
    estado
from {{ ref('cliente') }}
