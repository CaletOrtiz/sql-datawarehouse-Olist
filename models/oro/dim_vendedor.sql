{{ config(alias='vendedor') }}

select
    row_number() over (order by id_vendedor) as id,
    id_vendedor,
    ciudad,
    estado
from {{ ref('vendedor') }}
