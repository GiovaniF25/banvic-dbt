with fonte_clientes as (
    select *
    from {{ source('erp', 'clientes') }}
)

, renomeado as (
    select
        cast(cod_cliente as int) as pk_cliente
        , cast(cod_localidade as int) as fk_localidade
        , trim(concat_ws(' ', primeiro_nome, ultimo_nome)) as nome_cliente
        , trim(cast(email as string)) as cliente_email
        , trim(cast(tipo_cliente as string)) as tipo_cliente
        , cast(data_inclusao as timestamp) as dt_inclusao
        , regexp_replace(cast(cpfcnpj as string), '[^a-zA-Z0-9]', '') as cpfcnpj_cliente
        , cast(data_nascimento as date) as dt_nascimento_cliente
        , trim(cast(endereco as string)) as endereco_cliente
        , regexp_replace(cast(cep as string), '[^0-9]', '') as cep_cliente
    from fonte_clientes
)

select * from renomeado