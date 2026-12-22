with fonte_clientes as (
    select *
    from {{ source('erp', 'clientes') }}
)

, renomeado as (
    select
        cast(cod_cliente as int) as pk_cliente,
        cast(cod_localidade as int) as fk_localidade,
        primeiro_nome || ' ' || ultimo_nome as nome_cliente,
        email as cliente_email,
        tipo_cliente,
        cast(data_inclusao as timestamp) as dt_inclusao,
        regexp_replace(cpfcnpj, '[^a-zA-Z0-9]', '') as cpfcnpj_cliente,
        cast(data_nascimento as date) as dt_nascimento_cliente,
        endereco as endereco_cliente,
        regexp_replace(cep, '[^0-9]', '') as cep_cliente
    from fonte_clientes
)

select * from renomeado