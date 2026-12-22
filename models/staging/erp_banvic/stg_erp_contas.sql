with fonte_contas as (
    select *
    from {{ source('erp', 'contas') }}
)

, renomeado as (
    select
        trim(cast(num_conta as string)) as pk_conta
        , cast(cod_cliente as int) as fk_cliente
        , cast(cod_agencia as int) as fk_agencia
        , cast(cod_colaborador as int) as fk_colaborador
        , trim(cast(tipo_conta as string)) as tipo_conta
        , cast(data_abertura as date) as dt_abertura_conta
        , cast(saldo_total as decimal(18, 2)) as saldo_total
        , cast(saldo_disponivel as decimal(18, 2)) as saldo_disponivel
        , cast(data_ultimo_lancamento as timestamp) as ts_ultimo_lancamento
    from fonte_contas
)

select * from renomeado