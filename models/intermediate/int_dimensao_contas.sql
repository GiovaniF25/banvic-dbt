with contas as (
    select *
    from {{ ref('stg_erp_contas') }}
)

select
    pk_conta
    , fk_cliente
    , fk_agencia
    , fk_colaborador
    , tipo_conta
    , dt_abertura_conta
    , ts_ultimo_lancamento
from contas