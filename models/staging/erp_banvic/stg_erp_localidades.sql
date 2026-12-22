with 
    fonte_localidades as (
        select * 
        from {{ source('erp', 'localidades') }}
        )
    , renomeado as (
        select
        cod_localidade as pk_localidade,
        cast(cidade as string) as cidades,
        cast(uf as string) as uf
        from fonte_localidades

    )

select *
from renomeado