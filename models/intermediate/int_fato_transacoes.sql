with transacoes as (
    select *
    from {{ ref('stg_erp_transacoes') }}
)

, contas as (
    select *
    from {{ ref('int_fato_contas') }}
)

, transacoes_enriquecidas as (
    select
        transacoes.pk_transacao
        , transacoes.fk_conta
        , contas.fk_cliente
        , contas.fk_agencia
        , contas.fk_colaborador
        , cast(date_format(
            transacoes.dt_transacao, 'yyyyMMdd'
          ) as int) as fk_data
        , transacoes.dt_transacao
        , transacoes.ts_transacao
        , transacoes.nome_transacao
        , transacoes.tipo_transacao
        , transacoes.valor_transacao

    from transacoes

    left join contas
        on transacoes.fk_conta = contas.pk_conta
)

select * from transacoes_enriquecidas