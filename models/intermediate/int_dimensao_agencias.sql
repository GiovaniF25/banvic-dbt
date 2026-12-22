with agencias as (
    select *
    from {{ ref('stg_erp_agencias') }}
)

, localidades as (
    select *
    from {{ ref('stg_erp_localidades') }}
)

, agencias_enriquecidas as (
    select
        agencias.pk_agencia
        , agencias.nome_agencia
        , agencias.endereco_agencia
        , agencias.tipo_agencia
        , agencias.dt_abertura_agencia
        , localidades.cidade as cidade_agencia
        , localidades.uf as uf_agencia
    from agencias
    left join localidades
        on agencias.fk_localidade = localidades.pk_localidade
)

select * from agencias_enriquecidas