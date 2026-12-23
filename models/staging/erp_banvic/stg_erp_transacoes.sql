with fonte_transacoes as (
    select *
    from {{ source('erp', 'transacoes') }}
)

, renomeado as (
    select
        cast(cod_transacao as bigint) as pk_transacao
        , trim(cast(num_conta as string)) as fk_conta
        , cast(data_transacao as date) as dt_transacao
        , cast(data_transacao as timestamp) as ts_transacao
        , trim(cast(nome_transacao as string)) as nome_transacao
        , cast(valor_transacao as decimal(28, 2)) as valor_transacao
    from fonte_transacoes
)

, classificado as (
    select
        *
        , case
            when valor_transacao > 0 then 'Crédito'
            when valor_transacao < 0 then 'Débito'
            else null
          end as tipo_transacao
    from renomeado
)

select * from classificado