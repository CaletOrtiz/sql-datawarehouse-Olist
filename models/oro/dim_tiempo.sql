{{ config(alias='tiempo') }}

with fechas as (
    select cast(fecha_compra as date) as fecha
    from {{ ref('pedido') }}
    where fecha_compra is not null

    union

    select cast(fecha_creacion as date) as fecha
    from {{ ref('resena') }}
    where fecha_creacion is not null
),
limites as (
    select min(fecha) as fecha_minima, max(fecha) as fecha_maxima
    from fechas
),
calendario as (
    select unnest(
        generate_series(fecha_minima, fecha_maxima, interval '1 day')
    )::date as fecha
    from limites
    where fecha_minima is not null
)
select
    cast(strftime(fecha, '%Y%m%d') as bigint) as id,
    fecha,
    cast(day(fecha) as tinyint) as dia,
    cast(month(fecha) as tinyint) as mes,
    year(fecha) as anio,
    case month(fecha)
        when 1 then 'enero'
        when 2 then 'febrero'
        when 3 then 'marzo'
        when 4 then 'abril'
        when 5 then 'mayo'
        when 6 then 'junio'
        when 7 then 'julio'
        when 8 then 'agosto'
        when 9 then 'septiembre'
        when 10 then 'octubre'
        when 11 then 'noviembre'
        when 12 then 'diciembre'
    end as mes_nombre,
    case dayofweek(fecha)
        when 0 then 'domingo'
        when 1 then 'lunes'
        when 2 then 'martes'
        when 3 then 'miercoles'
        when 4 then 'jueves'
        when 5 then 'viernes'
        when 6 then 'sabado'
    end as dia_nombre,
    cast(case when month(fecha) <= 6 then 1 else 2 end as tinyint) as semestre,
    case
        when month(fecha) <= 6 then 'primer_semestre'
        else 'segundo_semestre'
    end as nombre_semestre
from calendario
