with clientes as (
    select *
    from {{ ref('stg_erp_clientes') }}
)

, localidades as (
    select *
    from {{ ref('stg_erp_localidades') }}
)

, clientes_enriquecido as (
    select
        clientes.pk_cliente
        , clientes.nome_cliente
        , clientes.cliente_email
        , clientes.tipo_cliente
        , clientes.cpfcnpj_cliente
        , clientes.dt_inclusao
        , clientes.dt_nascimento_cliente
        , clientes.endereco_cliente
        , clientes.cep_cliente
        , localidades.cidade as cidade_cliente
        , localidades.uf as uf_cliente

    from clientes
    left join localidades
        on clientes.fk_localidade = localidades.pk_localidade
)

select * from clientes_enriquecido