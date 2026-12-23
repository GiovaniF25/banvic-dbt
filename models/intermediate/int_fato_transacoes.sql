with transacoes as (
    select *
    from {{ ref('stg_erp_transacoes') }}
)

, contas as (
    select *
    from {{ ref('int_fato_contas') }}
)

, datas as (
    select
        pk_data
        , dt_data
    from {{ ref('int_dimensao_datas') }}
)

, joined as (
    select
        transacoes.pk_transacao
        , transacoes.fk_conta
        , contas.fk_cliente
        , contas.fk_agencia
        , contas.fk_colaborador
        , datas.pk_data as fk_data
        , transacoes.dt_transacao
        , transacoes.ts_transacao
        , transacoes.nome_transacao
        , transacoes.tipo_transacao
        , transacoes.valor_transacao

    from transacoes

    left join contas
        on transacoes.fk_conta = contas.pk_conta

    left join datas
        on transacoes.dt_transacao = datas.dt_data
)

select * from joined