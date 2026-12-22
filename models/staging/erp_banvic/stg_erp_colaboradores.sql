with fonte_colaboradores as (
    select *
    from {{ source('erp', 'colaboradores') }}
)

, renomeado as (
    select
        cast(cod_colaborador as int) as pk_colaborador
        , cast(cod_localidade as int) as fk_localidade
        , trim(concat_ws(' ', primeiro_nome, ultimo_nome)) as nome_colaborador
        , trim(cast(email as string)) as colaborador_email
        , regexp_replace(cast(cpf as string), '[^0-9]', '') as cpf_colaborador
        , cast(data_nascimento as date) as dt_nascimento_colaborador
        , trim(cast(endereco as string)) as endereco_colaborador
        , regexp_replace(cast(cep as string), '[^0-9]', '') as cep_colaborador
    from fonte_colaboradores
)

select * from renomeado