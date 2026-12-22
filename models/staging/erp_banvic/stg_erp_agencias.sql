with fonte_agencias as (
    select *
    from {{ source('erp', 'agencias') }}
)

, renomeado as (
    select
        cast(cod_agencia as int) as pk_agencia
        , cast(cod_localidade as int) as fk_localidade
        , trim(cast(nome as string)) as nome_agencia
        , trim(cast(endereco as string)) as endereco_agencia
        , trim(cast(tipo_agencia as string)) as tipo_agencia
        , cast(data_abertura as date) as dt_abertura_agencia
    from fonte_agencias
)

select * from renomeado